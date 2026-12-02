library(tibble)

x <- load_parquet("tables")

x <- ss_(
  x,
  x$field %!=% "definition",
  cmatch(x, c("field", "value", "entity", "source"))
)

gv_(x, "field") <- cheapr::val_replace(
  x$field,
  "label/code",
  "code"
)

collapse::setrename(x, toupper)

x <- ss_(
  x,
  whichv_(x$ENTITY == "axis" & x$FIELD == "values", TRUE)
)

x <- av_(
  x,
  .id = collapse::seq_row(x),
  .tbl = csum_(x$FIELD == "pos" & x$VALUE == "1" & x$ENTITY == "axis"),
  .head = as.integer(x$ENTITY == "axis")
) |>
  collapse::gby(.tbl) |>
  collapse::mtt(.row = csum_(SOURCE == "pcsRow/@codes")) |>
  collapse::gby(.row) |>
  collapse::mtt(
    .cell = cheapr::lag_(csum_(SOURCE == "pcsRow/axis/@values"), -1L)
  ) |>
  collapse::fungroup() |>
  collapse::colorderv(c(".head", ".id", ".tbl", ".row", ".cell"))

# tables ------------------------------------------------------------------

heads <- ss_(
  x,
  x$.head %==% 1L,
  cmatch(x, c(".tbl", "FIELD", "VALUE"))
) |>
  collapse::gby(.tbl) |>
  collapse::mtt(.pos = csum_(FIELD == "pos")) |>
  collapse::fungroup() |>
  collapse::colorderv(c(".tbl", ".pos"))

heads <- cheapr::col_c(
  ss_(heads, heads$FIELD %==% "title", names(heads) %!=% "FIELD") |>
    name_(c("table", "axis", "title")),
  code = ss_(heads, heads$FIELD %==% "code")$VALUE,
  label = ss_(heads, heads$FIELD %==% "label")$VALUE
) |>
  collapse:::qTBL()

heads |> print(n = 100)

# rows/cells --------------------------------------------------------------

tails <- ss_(x, x$.head %==% 0L, names(x) %!iin% c(".head", "ENTITY"))

# no. of codes in each row ------------------------------------------------
CODES <- ss_(
  tails,
  tails$FIELD %==% "codes",
  cmatch(tails, c(".tbl", ".row", "VALUE"))
)
collapse::setrename(CODES, .tbl = "table", .row = "row", VALUE = "codes")
collapse::settfmv(CODES, "codes", as.integer)
CODES

# no. of values in each cell ----------------------------------------------
VALUES <- ss_(
  tails,
  tails$FIELD %==% "values",
  cmatch(tails, c(".tbl", ".row", ".cell", "VALUE"))
)
collapse::setrename(
  VALUES,
  .tbl = "table",
  .row = "row",
  .cell = "cell",
  VALUE = "values"
)
collapse::settfmv(VALUES, "values", as.integer)
VALUES

# tails -------------------------------------------------------------------
tails <- ss_(
  tails,
  tails$FIELD %!iin% c("codes", "values"),
  colnames(tails) %!=% "SOURCE"
)

tails <- av_(tails, axis = fill_(if_(tails$FIELD == "pos", tails$VALUE, NA)))
tails <- ss_(tails, tails$FIELD %!=% "pos")
tails <- av_(tails, title = fill_(if_(tails$FIELD == "title", tails$VALUE, NA)))
tails <- ss_(tails, tails$FIELD %!=% "title")
tails <- av_(tails, code = if_(tails$FIELD == "code", tails$VALUE, NA))
tails <- av_(
  tails,
  value = cheapr::lag_(if_(tails$FIELD == "value", tails$VALUE, NA), -1L)
)
tails <- ss_(
  tails,
  cheapr::which_not_na(tails$code),
  cmatch(
    tails,
    c(".tbl", ".row", ".cell", "axis", "title", "code", "value")
  )
)

heads
tails |> print(n = 100)
