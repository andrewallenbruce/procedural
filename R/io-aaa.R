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
order_file <- function() {
  x <- load_parquet("order")
  collapse::setrename(x, description_long = "description")
  x <- av_(x, table = csum_(x$valid == 0L))
  gv_(x, cols_(x, "description_short", TRUE))
}

#' @noRd
order_table <- function() {
  x <- order_file()
  x <- ss_(x, x$valid %==% 0L, c("code", "description"))
  collapse::setrename(x, code = "table")
  av_(x, id = irow_(x))
}

#' @noRd
order_code <- function() {
  x <- order_file()
  x <- ss_(x, x$valid %==% 1L, c("code", "description"))
  av_(x, id = irow_(x))
}

#' @noRd
process_order <- function() {
  x <- order_file() |>
    collapse::rsplit(~valid) |>
    name_(c("table", "code")) |>
    purrr::map(\(x) gv_(x, c("table", "code")))

  x$code <- av_(x$code, id = irow_(x$code))
  collapse::setrename(x$table, table = "id", code = "table")

  gv_(x$code, "table") <- NULL

  x$row <- collapse::qTBL(
    cheapr::col_c(
      id = seq_along(uniq_(substr(x$code$code, 1L, 4L))),
      row = uniq_(substr(x$code$code, 1L, 4L)),
      table = runs_(substr(uniq_(substr(x$code$code, 1L, 4L)), 1L, 3L))
    )
  )

  x$table <- av_(x$table, rows = count_(x$row$table)$count, where = "end")
  x$table <- av_(
    x$table,
    start = csum_(c_(1L, x$table$rows))[irow_(x$table)],
    where = "end"
  )
  x$table <- av_(x$table, end = lead_(x$table$start) - 1L, where = "end")

  i <- nrow_(x$table)

  x$table$end[i] <- x$table$start[i] + x$table$rows[i] - 1L

  gv_(x$row, "table") <- NULL

  x$cell <- collapse::qTBL(
    cheapr::col_c(
      id = seq_along(uniq_(substr(x$code$code, 1L, 5L))),
      cell = uniq_(substr(x$code$code, 1L, 5L)),
      row = runs_(substr(uniq_(substr(x$code$code, 1L, 5L)), 1L, 4L))
    )
  )

  x$row <- av_(x$row, cells = count_(x$cell$row)$count, where = "end")
  x$row <- av_(
    x$row,
    start = csum_(c_(1L, x$row$cells))[irow_(x$row)],
    where = "end"
  )
  x$row <- av_(x$row, end = lead_(x$row$start) - 1L, where = "end")

  i <- nrow_(x$row)

  x$row$end[i] <- x$row$start[i] + x$row$cells[i] - 1L

  gv_(x$cell, "row") <- NULL

  x$atom <- collapse::qTBL(
    cheapr::col_c(
      id = seq_along(uniq_(substr(x$code$code, 1L, 6L))),
      atom = uniq_(substr(x$code$code, 1L, 6L)),
      cell = runs_(substr(uniq_(substr(x$code$code, 1L, 6L)), 1L, 5L))
    )
  )

  x$cell <- av_(x$cell, atoms = count_(x$atom$cell)$count, where = "end")
  x$cell <- av_(
    x$cell,
    start = csum_(c_(1L, x$cell$atoms))[irow_(x$cell)],
    where = "end"
  )
  x$cell <- av_(x$cell, end = lead_(x$cell$start) - 1L, where = "end")

  i <- nrow_(x$cell)

  x$cell$end[i] <- x$cell$start[i] + x$cell$atoms[i] - 1L

  gv_(x$atom, "cell") <- NULL

  x$code <- av_(
    x$code,
    atom = runs_(substr(x$code$code, 1L, 6L)),
    where = "end"
  )

  x$atom <- av_(x$atom, codes = count_(x$code$atom)$count, where = "end")
  x$atom <- av_(
    x$atom,
    start = csum_(c_(1L, x$atom$codes))[irow_(x$atom)],
    where = "end"
  )
  x$atom <- av_(x$atom, end = lead_(x$atom$start) - 1L, where = "end")

  i <- nrow_(x$atom)

  x$atom$end[i] <- x$atom$start[i] + x$atom$codes[i] - 1L

  gv_(x$code, "atom") <- NULL

  x$system <- collapse::qTBL(
    cheapr::col_c(
      id = runs_(substr(x$table$table, 1L, 2L)),
      system = substr(x$table$table, 1L, 2L)
    )
  )

  x$system <- av_(
    uniq_(x$system),
    tables = count_(x$system$id)$count,
    where = "end"
  )
  x$system <- av_(
    x$system,
    start = csum_(c_(1L, x$system$tables))[irow_(x$system)],
    where = "end"
  )
  x$system <- av_(x$system, end = lead_(x$system$start) - 1L, where = "end")

  i <- nrow_(x$system)

  x$system$end[i] <- x$system$start[i] + x$system$tables[i] - 1L

  x$section <- collapse::qTBL(
    cheapr::col_c(
      id = runs_(substr(x$system$system, 1L, 1L)),
      section = substr(x$system$system, 1L, 1L)
    )
  )

  x$section <- av_(
    uniq_(x$section),
    systems = count_(x$section$id)$count,
    where = "end"
  )
  x$section <- av_(
    x$section,
    start = csum_(c_(1L, x$section$systems))[irow_(x$section)],
    where = "end"
  )
  x$section <- av_(x$section, end = lead_(x$section$start) - 1L, where = "end")

  i <- nrow_(x$section)

  x$section$end[i] <- x$section$start[i] + x$section$systems[i] - 1L

  list(
    section = x$section,
    system = x$system,
    table = x$table,
    row = x$row,
    cell = x$cell,
    atom = x$atom,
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
