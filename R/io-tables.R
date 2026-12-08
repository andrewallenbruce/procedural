#' @noRd
process_tables <- function(extra = FALSE) {
  x <- load_parquet("tables")

  x <- ss_(
    x,
    x$field %!=% "definition",
    c("field", "value", "entity", "source")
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
    id = srow_(x),
    table = csum_(x$FIELD == "pos" & x$VALUE == "1" & x$ENTITY == "axis"),
    head = as.integer(x$ENTITY == "axis")
  ) |>
    collapse::gby(table) |>
    collapse::mtt(row = csum_(SOURCE == "pcsRow/@codes")) |>
    collapse::gby(row) |>
    collapse::mtt(
      cell = lead_(csum_(SOURCE == "pcsRow/axis/@values"))
    ) |>
    collapse::fungroup() |>
    corder_(c("head", "id", "table", "row", "cell"))

  # Tables ------------------------------------------------------------------

  heads <- ss_(x, x$head %==% 1L, c("table", "FIELD", "VALUE")) |>
    collapse::gby(table) |>
    collapse::mtt(axis = csum_(FIELD == "pos")) |>
    collapse::fungroup() |>
    corder_(c("table", "axis"))

  heads <- cheapr::col_c(
    ss_(heads, heads$FIELD %==% "title", c("table", "axis", "VALUE")) |>
      name_(c("table", "axis", "title")),
    code = ss_(heads, heads$FIELD %==% "code")$VALUE,
    label = ss_(heads, heads$FIELD %==% "label")$VALUE
  ) |>
    collapse::qTBL()

  # Rows|Cells --------------------------------------------------------------

  tails <- ss_(x, x$head %==% 0L, cols_(x, c("head", "ENTITY"), TRUE))

  if (extra) {
    ## No. of Codes in each Row
    CODES <- ss_(
      tails,
      tails$FIELD %==% "codes",
      c("table", "row", "VALUE")
    )
    collapse::setrename(CODES, VALUE = "codes")
    collapse::settfmv(CODES, "codes", as.integer)

    ## No. of Values in each Cell

    VALUES <- ss_(
      tails,
      tails$FIELD %==% "values",
      c("table", "row", "cell", "VALUE")
    )
    collapse::setrename(VALUES, VALUE = "codes")
    collapse::settfmv(VALUES, "codes", as.integer)
  }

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
    value = lead_(if_(tails$FIELD == "value", tails$VALUE, NA))
  )
  tails <- ss_(
    tails,
    whichnotNA_(tails$code),
    c("table", "row", "cell", "axis", "title", "code", "value")
  )
  collapse::settfmv(tails, "axis", as.integer)

  if (!extra) {
    return(list(Tables = heads, Rows = tails))
  }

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
