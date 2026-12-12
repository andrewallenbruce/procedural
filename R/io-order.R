#' @noRd
order_file <- function(profile = c("index", "table", "code")) {
  x <- load_parquet("order")
  collapse::setrename(x, description_long = "description")
  x <- av_(x, table = csum_(x$valid == 0L))
  x <- gv_(x, c("table", "order", "valid", "code", "description"))

  prof_ <- rlang::arg_match(profile)

  if (prof_ == "index") {
    return(x)
  }

  if (prof_ == "table") {
    x <- ss_(x, x$valid %==% 0L, c("code", "description"))
    collapse::setrename(x, code = "table")
    return(av_(x, id = irow_(x)))
  }

  if (prof_ == "code") {
    x <- ss_(x, x$valid %==% 1L, c("code", "description"))
    return(av_(x, id = irow_(x)))
  }
}

#' @noRd
process_order <- function() {
  x <- order_file("index") |>
    collapse::rsplit(~valid) |>
    name_(c("Tables", "Codes")) |>
    purrr::map(\(x) gv_(x, c("table", "code")))

  gv_(x$Codes, "table") <- NULL
  x$Codes <- av_(x$Codes, id = irow_(x$Codes))

  collapse::setrename(x$Tables, table = "id", code = "table")

  # Create Rows -------------------------------------------------------------
  U <- uniq_(substr(x$Codes$code, 1L, 4L))

  x$Rows <- collapse::qTBL(
    cheapr::fast_df(
      .args = list(id = seq_along(U), row = U, table = runs_(substr(U, 1L, 3L)))
    )
  )

  # Complete Tables ---------------------------------------------------------
  x$Tables <- av_(x$Tables, rows = count_(x$Rows$table)$count, where = "end")
  x$Tables <- av_(
    x$Tables,
    start = csum_(c_(1L, x$Tables$rows))[irow_(x$Tables)],
    where = "end"
  )
  x$Tables <- av_(x$Tables, end = lead_(x$Tables$start) - 1L, where = "end")

  i <- nrow_(x$Tables)

  x$Tables$end[i] <- x$Tables$start[i] + x$Tables$rows[i] - 1L

  gv_(x$Rows, "table") <- NULL

  # Create Cells ------------------------------------------------------------
  U <- uniq_(substr(x$Codes$code, 1L, 5L))

  x$Cells <- collapse::qTBL(
    cheapr::fast_df(
      .args = list(id = seq_along(U), cell = U, row = runs_(substr(U, 1L, 4L)))
    )
  )

  # Complete Rows -----------------------------------------------------------
  x$Rows <- av_(x$Rows, cells = count_(x$Cells$row)$count, where = "end")
  x$Rows <- av_(
    x$Rows,
    start = csum_(c_(1L, x$Rows$cells))[irow_(x$Rows)],
    where = "end"
  )
  x$Rows <- av_(x$Rows, end = lead_(x$Rows$start) - 1L, where = "end")

  i <- nrow_(x$Rows)

  x$Rows$end[i] <- x$Rows$start[i] + x$Rows$cells[i] - 1L

  gv_(x$Cells, "row") <- NULL

  # Create Atoms ------------------------------------------------------------
  U <- uniq_(substr(x$Codes$code, 1L, 6L))

  x$Atoms <- collapse::qTBL(
    cheapr::fast_df(
      .args = list(id = seq_along(U), atom = U, cell = runs_(substr(U, 1L, 5L)))
    )
  )

  # Complete Cells ----------------------------------------------------------
  x$Cells <- av_(x$Cells, atoms = count_(x$Atoms$cell)$count, where = "end")
  x$Cells <- av_(
    x$Cells,
    start = csum_(c_(1L, x$Cells$atoms))[irow_(x$Cells)],
    where = "end"
  )
  x$Cells <- av_(x$Cells, end = lead_(x$Cells$start) - 1L, where = "end")

  i <- nrow_(x$Cells)

  x$Cells$end[i] <- x$Cells$start[i] + x$Cells$atoms[i] - 1L

  gv_(x$Atoms, "cell") <- NULL

  # Complete Atoms ----------------------------------------------------------
  x$Atoms <- av_(
    x$Atoms,
    codes = count_(runs_(substr(x$Codes$code, 1L, 6L)))$count,
    where = "end"
  )
  x$Atoms <- av_(
    x$Atoms,
    start = csum_(c_(1L, x$Atoms$codes))[irow_(x$Atoms)],
    where = "end"
  )
  x$Atoms <- av_(x$Atoms, end = lead_(x$Atoms$start) - 1L, where = "end")

  i <- nrow_(x$Atoms)

  x$Atoms$end[i] <- x$Atoms$start[i] + x$Atoms$codes[i] - 1L

  # Create Systems ----------------------------------------------------------
  U <- substr(x$Tables$table, 1L, 2L)

  x$Systems <- collapse::qTBL(cheapr::fast_df(
    .args = list(id = runs_(U), system = U)
  ))

  x$Systems <- av_(
    uniq_(x$Systems),
    tables = count_(x$Systems$id)$count,
    where = "end"
  )
  x$Systems <- av_(
    x$Systems,
    start = csum_(c_(1L, x$Systems$tables))[irow_(x$Systems)],
    where = "end"
  )
  x$Systems <- av_(x$Systems, end = lead_(x$Systems$start) - 1L, where = "end")

  i <- nrow_(x$Systems)

  x$Systems$end[i] <- x$Systems$start[i] + x$Systems$tables[i] - 1L

  # Create Sections ---------------------------------------------------------
  U <- substr(x$Systems$system, 1L, 1L)

  x$Sections <- collapse::qTBL(cheapr::fast_df(
    .args = list(id = runs_(U), section = U)
  ))

  x$Sections <- av_(
    uniq_(x$Sections),
    systems = count_(x$Sections$id)$count,
    where = "end"
  )
  x$Sections <- av_(
    x$Sections,
    start = csum_(c_(1L, x$Sections$systems))[irow_(x$Sections)],
    where = "end"
  )
  x$Sections <- av_(
    x$Sections,
    end = lead_(x$Sections$start) - 1L,
    where = "end"
  )

  i <- nrow_(x$Sections)

  x$Sections$end[i] <- x$Sections$start[i] + x$Sections$systems[i] - 1L

  list(
    Sections = x$Sections,
    Systems = x$Systems,
    Tables = x$Tables,
    Rows = x$Rows,
    Cells = x$Cells,
    Atoms = x$Atoms,
    Codes = x$Codes
  )
}
