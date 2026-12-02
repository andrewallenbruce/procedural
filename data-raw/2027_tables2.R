library(tibble)

x <- load_parquet("tables")

x <- ss_(
  x,
  x$field %!=% "definition",
  colmatch(x, c("field", "value", "entity", "source"))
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
  colmatch(x, c(".tbl", "FIELD", "VALUE"))
) |>
  collapse::gby(.tbl) |>
  collapse::mtt(.pos = csum_(FIELD == "pos")) |>
  collapse::fungroup() |>
  collapse::colorderv(c(".tbl", ".pos"))

heads <- cheapr::col_c(
  ss_(heads, heads$FIELD %==% "title", cols_(heads, "FIELD", TRUE)) |>
    name_(c("table", "axis", "title")),
  code = ss_(heads, heads$FIELD %==% "code")$VALUE,
  label = ss_(heads, heads$FIELD %==% "label")$VALUE
) |>
  collapse:::qTBL()

# rows/cells --------------------------------------------------------------

tails <- ss_(x, x$.head %==% 0L, cols_(x, c(".head", "ENTITY"), TRUE))

# No. of Codes in each Row ------------------------------------------------
CODES <- ss_(
  tails,
  tails$FIELD %==% "codes",
  colmatch(tails, c(".tbl", ".row", "VALUE"))
)
collapse::setrename(CODES, .tbl = "table", .row = "row", VALUE = "codes")
collapse::settfmv(CODES, "codes", as.integer)
CODES

# No. of Values in each Cell ----------------------------------------------
VALUES <- ss_(
  tails,
  tails$FIELD %==% "values",
  colmatch(tails, c(".tbl", ".row", ".cell", "VALUE"))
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
  cols_(tails, "SOURCE", TRUE)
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
  colmatch(
    tails,
    c(".tbl", ".row", ".cell", "axis", "title", "code", "value")
  )
)

heads
tails |> print(n = 100)
