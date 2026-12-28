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
  ),
  cols = NULL
) {
  parq_ <- pkg_files("parquet")
  prof_ <- rlang::arg_match(profile)
  patt_ <- p_("icd10pcs_", prof_)
  path_ <- grep(patt_, parq_, value = TRUE, perl = TRUE)
  if (length(path_) != 1L) {
    stop(sprintf("%d paths returned; Load one at a time", length(path_)))
  }
  nanoparquet::read_parquet(file = path_, col_select = cols)
}

#' @noRd
device_aggregation_file <- function() {
  x <- load_parquet("deviceAggregation", c("field", "value", "source"))
  i <- x$source == "aggregate/device"
  x <- av_(x, id = csum_(i), device = fill_if_(i, x$value))
  x <- ss_(x, x$source %!=% "aggregate/device")
  i <- x$field == "operation"
  x <- av_(x, operation = fill_if_(i, x$value))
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
    uniq_(gv_(x, c("id", "device", "operation"))),
    on = "id"
  ) |>
    corder_(c(
      "id",
      "code",
      "device",
      "operation",
      "parent",
      "body_system"
    ))
}

#' @noRd
conversion_file <- function() {
  x <- load_parquet("conversion")
  m <- if_na_(x$mday_effective, x$comment, x$mday_effective)
  m <- p_(x$year_effective, "-", gsub(".", "-", m, fixed = TRUE))
  x <- av_(x, date_effective = as.Date(m, format = "%Y-%m-%d"))

  collapse::setrename(
    x,
    current_code = "current",
    prior_code = "prior",
    date_effective = "date",
    year_effective = "year"
  )

  collapse::settfmv(x, "year", as.integer)
  gv_(x, c("year", "date", "change", "current", "prior")) |>
    collapse::rsplit(~year)
}
