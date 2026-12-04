#' @noRd
process_tables2 <- function() {
  x <- load_parquet("tables")

  x <- ss_(
    x,
    x$field %!=% "definition",
    colmatch(x, c("field", "value", "entity", "source"))
  )

  gv_(x, "field") <- cheapr::val_replace(
    gv_(x, "field"),
    "label/code",
    "code"
  )

  collapse::setrename(x, toupper)

  x <- ss_(x, whichv_(x$ENTITY == "axis" & x$FIELD == "values", TRUE))

  x <- av_(
    x,
    .id = collapse::seq_row(x),
    table = csum_(x$FIELD == "pos" & x$VALUE == "1" & x$ENTITY == "axis"),
    .head = as.integer(x$ENTITY == "axis")
  ) |>
    collapse::gby(table) |>
    collapse::mtt(row = csum_(SOURCE == "pcsRow/@codes")) |>
    collapse::gby(row) |>
    collapse::mtt(
      cell = lag_(csum_(SOURCE == "pcsRow/axis/@values"), -1L)
    ) |>
    collapse::fungroup() |>
    collapse::colorderv(c(".head", ".id", "table", "row", "cell"))

  # Tables ------------------------------------------------------------------

  heads <- ss_(x, x$.head %==% 1L, colmatch(x, c("table", "FIELD", "VALUE"))) |>
    collapse::gby(table) |>
    collapse::mtt(.pos = csum_(FIELD == "pos")) |>
    collapse::fungroup() |>
    collapse::colorderv(c("table", ".pos"))

  heads <- cheapr::col_c(
    ss_(heads, heads$FIELD %==% "title", cols_(heads, "FIELD", TRUE)) |>
      name_(c("table", "axis", "title")),
    code = ss_(heads, heads$FIELD %==% "code")$VALUE,
    label = ss_(heads, heads$FIELD %==% "label")$VALUE
  ) |>
    collapse::qTBL()

  # Rows|Cells --------------------------------------------------------------

  tails <- ss_(x, x$.head %==% 0L, cols_(x, c(".head", "ENTITY"), TRUE))

  ## No. of Codes in each Row

  CODES <- ss_(
    tails,
    tails$FIELD %==% "codes",
    colmatch(tails, c("table", "row", "VALUE"))
  )
  collapse::setrename(CODES, VALUE = "codes")
  collapse::settfmv(CODES, "codes", as.integer)

  ## No. of Values in each Cell

  VALUES <- ss_(
    tails,
    tails$FIELD %==% "values",
    colmatch(tails, c("table", "row", "cell", "VALUE"))
  )
  collapse::setrename(VALUES, VALUE = "codes")
  collapse::settfmv(VALUES, "codes", as.integer)

  # tails -------------------------------------------------------------------
  tails <- ss_(
    tails,
    tails$FIELD %!iin% c("codes", "values"),
    cols_(tails, "SOURCE", TRUE)
  )
  tails <- av_(tails, axis = fill_(if_(tails$FIELD == "pos", tails$VALUE, NA)))
  tails <- ss_(tails, tails$FIELD %!=% "pos")
  tails <- av_(
    tails,
    title = fill_(if_(tails$FIELD == "title", tails$VALUE, NA))
  )
  tails <- ss_(tails, tails$FIELD %!=% "title")
  tails <- av_(tails, code = if_(tails$FIELD == "code", tails$VALUE, NA))
  tails <- av_(
    tails,
    value = lag_(
      if_(tails$FIELD == "value", tails$VALUE, NA),
      -1L
    )
  )
  tails <- ss_(
    tails,
    cheapr::which_not_na(tails$code),
    colmatch(
      tails,
      c("table", "row", "cell", "axis", "title", "code", "value")
    )
  )
  collapse::settfmv(tails, "axis", as.integer)

  list(
    Tables = heads,
    Rows = tails,
    n_CODES = CODES,
    n_VALS = VALUES,
    Summary = cheapr::col_c(
      collapse::fcountv(
        ss_(tails, tails$axis %==% 4L),
        cols = "table",
        name = "rows"
      ),
      codes = unname(collapse::fsum(CODES$codes, CODES$table))
    ) |>
      collapse::qTBL()
  )
}

#' @noRd
process_tables <- function(add_order = FALSE) {
  x <- load_parquet("tables")
  collapse::setrename(x, table = "record_index")
  x <- ss_(
    x,
    x$field %!iin% c("definition", "values"),
    colmatch(x, c("table", "entity", "field", "value"))
  )

  gv_(x, "field") <- cheapr::val_replace(x$field, "label/code", "code")

  x <- collapse::rsplit(x, ~table, keep.by = TRUE)
  x <- purrr::map(x, map_tables)
  x <- rbind_(x)
  collapse::setrename(x, axis = "pos")
  collapse::settfmv(x, "axis", as.integer)

  if (add_order) {
    x <- add_tables_order(x)
  }
  return(x)
}

#' @noRd
map_tables <- function(x) {
  tab <- ss_(
    x,
    x$entity %==% "axis",
    cols_(x, c("table", "entity"), TRUE)
  ) |>
    collapse::rsplit(~field) |>
    collapse::qTBL() |>
    collapse::colorderv(c("pos", "title", "code", "label"))

  grab <- \(x, n) pull_(ss_(x, x[["field"]] %==% n), "value")

  row <- av_(
    ss_(
      x,
      x$entity %!iin% c("axis", "pcsRow"),
      cols_(x, c("table", "entity"), TRUE)
    ),
    row = csum_(x$field == "pos")
  )
  # row <- av_(row, row = csum_(row$field == "pos"))
  row$field <- cheapr::val_replace(row$field, "value", "label")

  row <- collapse::rsplit(row, ~row) |>
    purrr::map(function(x) {
      cheapr::col_c(
        .args = list(
          cheapr::fast_df(
            .args = list(
              pos = grab(x, "pos"),
              title = grab(x, "title")
            )
          ),
          cheapr::fast_df(
            .args = list(
              code = grab(x, "code"),
              label = grab(x, "label")
            )
          )
        )
      )
    })

  row <- rbind_(tab, rbind_(row))
  av_(row, table = rep.int(x$table[1L], nrow_(row)))
}

#' @noRd
add_tables_order <- function(x) {
  o <- process_order()
  o <- ss_(o, o$valid %==% 0L, cols_(o, "order", TRUE))
  collapse::setrename(o, axis = "valid", label = "description")
  rbind_(x, av_(o, title = rep.int("Table", nrow_(o)))) |>
    rorderv_(c("table", "axis"))
}
