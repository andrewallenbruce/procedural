#' @noRd
order_file <- function(profile = c("index", "tables", "codes")) {
  x <- load_parquet("order")
  collapse::setrename(x, description_long = "description")
  x <- av_(x, table = csum_(x$valid == 0L))
  x <- gv_(x, c("table", "order", "valid", "code", "description"))

  prof_ <- rlang::arg_match(profile)

  if (prof_ == "index") {
    return(x)
  }

  if (prof_ == "tables") {
    x <- ss_(x, x$valid %==% 0L, c("code", "description"))
    collapse::setrename(x, code = "table")
    return(av_(x, id = irow_(x)))
  }

  if (prof_ == "codes") {
    x <- ss_(x, x$valid %==% 1L, c("code", "description"))
    return(av_(x, id = irow_(x)))
  }
}

#' @noRd
process_order <- function(profile = NULL) {
  x <- order_file("index") |>
    collapse::rsplit(~valid) |>
    name_(c("Tables", "Codes")) |>
    purrr::map(\(x) gv_(x, c("table", "code")))

  gv_(x$Codes, "table") <- NULL
  x$Codes <- av_(x$Codes, id = irow_(x$Codes))
  collapse::setrename(x$Tables, table = "id", code = "table")

  # Create Rows -------------------------------------------------------------
  U <- uniq_(substr(x$Codes$code, 1L, 4L))
  x$Rows <- fdf_(id = seq_along(U), row = U, table = runs_(substr(U, 1L, 3L)))
  # Complete Tables ---------------------------------------------------------
  x$Tables <- av2_(x$Tables, rows = count_(x$Rows$table)$count)
  x$Tables <- av2_(
    x$Tables,
    start = csum_(c_(1L, x$Tables$rows))[irow_(x$Tables)]
  )
  x$Tables <- av_(x$Tables, end = lead_(x$Tables$start) - 1L)
  i <- nrow_(x$Tables)
  x$Tables$end[i] <- x$Tables$start[i] + x$Tables$rows[i] - 1L
  gv_(x$Rows, "table") <- NULL

  # Create Cells ------------------------------------------------------------
  U <- uniq_(substr(x$Codes$code, 1L, 5L))
  x$Cells <- fdf_(id = seq_along(U), cell = U, row = runs_(substr(U, 1L, 4L)))

  # Complete Rows -----------------------------------------------------------
  x$Rows <- av2_(x$Rows, cells = count_(x$Cells$row)$count)
  x$Rows <- av2_(x$Rows, start = csum_(c_(1L, x$Rows$cells))[irow_(x$Rows)])
  x$Rows <- av2_(x$Rows, end = lead_(x$Rows$start) - 1L)
  i <- nrow_(x$Rows)
  x$Rows$end[i] <- x$Rows$start[i] + x$Rows$cells[i] - 1L
  gv_(x$Cells, "row") <- NULL

  # Create Atoms ------------------------------------------------------------
  U <- uniq_(substr(x$Codes$code, 1L, 6L))
  x$Atoms <- fdf_(id = seq_along(U), atom = U, cell = runs_(substr(U, 1L, 5L)))

  # Complete Cells ----------------------------------------------------------
  x$Cells <- av2_(x$Cells, atoms = count_(x$Atoms$cell)$count)
  x$Cells <- av2_(x$Cells, start = csum_(c_(1L, x$Cells$atoms))[irow_(x$Cells)])
  x$Cells <- av_(x$Cells, end = lead_(x$Cells$start) - 1L)
  i <- nrow_(x$Cells)
  x$Cells$end[i] <- x$Cells$start[i] + x$Cells$atoms[i] - 1L
  gv_(x$Atoms, "cell") <- NULL

  # Complete Atoms ----------------------------------------------------------
  x$Atoms <- av_(
    x$Atoms,
    codes = count_(runs_(substr(x$Codes$code, 1L, 6L)))$count
  )
  x$Atoms <- av_(x$Atoms, start = csum_(c_(1L, x$Atoms$codes))[irow_(x$Atoms)])
  x$Atoms <- av_(x$Atoms, end = lead_(x$Atoms$start) - 1L)

  i <- nrow_(x$Atoms)
  x$Atoms$end[i] <- x$Atoms$start[i] + x$Atoms$codes[i] - 1L

  # Create Systems ----------------------------------------------------------
  U <- substr(x$Tables$table, 1L, 2L)
  x$Systems <- fdf_(id = runs_(U), system = U)
  x$Systems <- av2_(uniq_(x$Systems), tables = count_(x$Systems$id)$count)
  x$Systems <- av2_(
    x$Systems,
    start = csum_(c_(1L, x$Systems$tables))[irow_(x$Systems)]
  )
  x$Systems <- av2_(x$Systems, end = lead_(x$Systems$start) - 1L)
  i <- nrow_(x$Systems)
  x$Systems$end[i] <- x$Systems$start[i] + x$Systems$tables[i] - 1L

  # Create Sections ---------------------------------------------------------
  U <- substr(x$Systems$system, 1L, 1L)
  x$Sections <- fdf_(id = runs_(U), section = U)
  x$Sections <- av2_(uniq_(x$Sections), systems = count_(x$Sections$id)$count)
  x$Sections <- av2_(
    x$Sections,
    start = csum_(c_(1L, x$Sections$systems))[irow_(x$Sections)]
  )
  x$Sections <- av_(x$Sections, end = lead_(x$Sections$start) - 1L)
  i <- nrow_(x$Sections)
  x$Sections$end[i] <- x$Sections$start[i] + x$Sections$systems[i] - 1L

  x <- list(
    Sections = x$Sections,
    Systems = x$Systems,
    Tables = x$Tables,
    Rows = x$Rows,
    Cells = x$Cells,
    Atoms = x$Atoms
  )

  if (is.null(profile)) {
    return(x)
  }
  switch(
    rlang::arg_match(
      profile,
      values = c("sections", "systems", "tables", "rows", "cells", "atoms")
    ),
    sections = x$Sections,
    systems = x$Systems,
    tables = x$Tables,
    rows = x$Rows,
    cells = x$Cells,
    atoms = x$Atoms
  )
}
