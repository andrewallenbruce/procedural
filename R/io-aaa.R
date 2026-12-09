#' @noRd
pkg_files <- function(ext = "parquet") {
  x <- system.file("extdata", package = "procedural", mustWork = TRUE)
  if (x == "") {
    stop("`extdata` directory not found")
  }
  x <- list.files(x, full.names = TRUE)
  if (length(x) == 0L) {
    stop("No files found in `extdata` directory")
  }
  # split by file path ext
  x <- split(x, sub(".*[.]([[:alnum:]]+)$", "\\1", x))
  if (!is.null(ext)) {
    i <- match_(ext, names(x))
    if (allNA_(i)) {
      stop(sprintf("No `.%s` files found", ext))
    }
    x <- x[[i]]
  }
  return(x)
}

#' @noRd
load_parquet <- function(
  profile = c(
    "index",
    "tables",
    "definitions",
    "order",
    "conversion",
    "deviceAggregation"
  )
) {
  parq_ <- pkg_files("parquet")
  prof_ <- rlang::arg_match(profile)
  patt_ <- p_("icd10pcs_", prof_)
  path_ <- grep(patt_, parq_, value = TRUE, perl = TRUE)
  if (length(path_) != 1L) {
    stop(sprintf("%d paths returned; Load one at a time", length(path_)))
  }
  nanoparquet::read_parquet(file = path_)
}

#' @noRd
process_devices <- function() {
  x <- ss_(
    load_parquet("deviceAggregation"),
    col = c("field", "value", "source")
  )
  i <- x$source == "aggregate/device"
  x <- av_(x, id = csum_(i), device = fill_(if_(i, x$value, NA_character_)))
  x <- ss_(x, x$source %!=% "aggregate/device")
  i <- x$field == "operation"
  x <- av_(x, operation = fill_(if_(i, x$value, NA_character_)))
  x <- ss_(x, x$field %!=% "operation")

  parents <- join_(
    name_(
      ss_(x, x$field %==% "parent/value", c("id", "value")),
      c("id", "code")
    ),
    name_(ss_(x, x$field %==% "parent", c("id", "value")), c("id", "parent")),
    on = "id"
  )

  parents <- join_(
    name_(
      ss_(x, x$source %==% "aggregate/bodySys", c("id", "value")),
      c("id", "body_system")
    ),
    parents,
    on = "id"
  )

  join_(
    parents,
    uniq_(ss_(x, col = c("id", "device", "operation"))),
    on = "id"
  ) |>
    corder_(c("id", "code", "device", "operation", "parent", "body_system"))
}

#' @noRd
process_order <- function() {
  x <- load_parquet("order")
  collapse::setrename(x, description_long = "description")
  x <- av_(x, table = csum_(x$valid == 0L))
  x <- gv_(x, cols_(x, "description_short", TRUE))
  split_order(x)
}

#' @noRd
split_order <- function(x) {
  x <- collapse::rsplit(x, ~valid) |>
    name_(c("table", "code")) |>
    purrr::map(\(x) gv_(x, c("table", "code", "description")))

  x$code <- av_(x$code, id = irow_(x$code))
  collapse::setrename(x$table, table = "id", code = "table")

  x$table <- join_(
    av_(x$table, codes = count_(x$code$table)$count),
    ss_(x$code, col = c("id", "table")) |>
      collapse::rsplit(~table) |>
      purrr::map(collapse::frange) |>
      collapse::unlist2d() |>
      collapse::qTBL() |>
      name_(c("id", "start", "end")) |>
      collapse::tfmv(c("id", "start", "end"), as.integer),
    on = "id"
  ) |>
    corder_(c(
      "id",
      "table",
      "description",
      "start",
      "end",
      "codes"
    ))

  gv_(x$code, "table") <- NULL

  x$system <- collapse::qTBL(
    cheapr::col_c(
      id = runs_(substr(x$table$table, 1L, 2L)),
      system = substr(x$table$table, 1L, 2L)
    )
  )

  x$system <- uniq_(x$system) |> av_(tables = count_(x$system$id)$count)
  x$system <- av_(x$system, start = csum_(c_(1L, x$system$tables))[irow_(x$system)])
  x$system <- av_(x$system, end = lead_(x$system$start) - 1L) |>
    gv_(c("id", "system", "start", "end", "tables"))

  i <- nrow_(x$system)

  x$system$end[i] <- x$system$start[i] + x$system$tables[i] - 1L

  x$section <- collapse::qTBL(
    cheapr::col_c(
      id = runs_(substr(x$system$system, 1L, 1L)),
      section = substr(x$system$system, 1L, 1L)
    )
  )

  x$section <- uniq_(x$section) |> av_(systems = count_(x$section$id)$count)
  x$section <- av_(x$section, start = csum_(c_(1L, x$section$systems))[irow_(x$section)])
  x$section <- av_(x$section, end = lead_(x$section$start) - 1L) |>
    gv_(c("id", "section", "start", "end", "systems"))

  i <- nrow_(x$section)

  x$section$end[i] <- x$section$start[i] + x$section$systems[i] - 1L

  list(
    section = x$section,
    system = x$system,
    table = x$table,
    code = x$code
  )
}

#' @noRd
process_conversion <- function() {
  x <- load_parquet("conversion")
  m <- if_(isna_(x$mday_effective), x$comment, x$mday_effective)
  m <- gsub(".", "-", m, fixed = TRUE)
  m <- p_(x$year_effective, "-", m)
  x <- av_(x, date_effective = as.Date(m, format = "%Y-%m-%d"))

  collapse::setrename(
    x,
    current_code = "current",
    prior_code = "prior",
    date_effective = "date",
    year_effective = "year"
  )

  collapse::settfmv(x, "year", as.integer)
  gv_(x, c("year", "date", "change", "current", "prior"))
}
