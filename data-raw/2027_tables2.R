x <- load_parquet("tables")
x <- ss_(
  x,
  x$field %!iin% c("definition"),
  names(x) %!iin% c("value_kind")
)
gv_(x, "field") <- cheapr::val_replace(x$field, "label/code", "code")

collapse::setrename(
  x,
  i_record = "record_index",
  i_entity = "entity_index",
  n_record = "record_node_id",
  n_entity = "entity_node_id",
  n_parent = "parent_entity_node_id",
  n_source = "source_node_id",
  ENTITY = "entity",
  FIELD = "field",
  VALUE = "value",
  SOURCE = "source"
)

x <- ss_(
  x,
  cheapr::which_(x$ENTITY == "axis" & x$FIELD == "values", TRUE),
  c("FIELD", "VALUE", "ENTITY", "SOURCE")
)

x <- av_(
  x,
  .id = collapse::seq_row(x),
  .tbl = csum_(x$FIELD == "pos" & x$VALUE == "1" & x$ENTITY == "axis"),
  .head = as.integer(x$ENTITY == "axis")
)

x <- collapse::gby(x, .tbl) |>
  collapse::mtt(.row = csum_(SOURCE == "pcsRow/@codes")) |>
  collapse::gby(.row) |>
  collapse::mtt(
    .cell = csum_(SOURCE == "pcsRow/axis/@values") |> cheapr::lag_(-1L)
  ) |>
  collapse::fungroup() |>
  collapse::colorderv(c(
    ".id",
    ".tbl",
    ".head",
    ".row",
    ".cell",
    "FIELD",
    "VALUE",
    "ENTITY",
    "SOURCE"
  ))

heads <- ss_(
  x,
  x$.head %==% 1L,
  names(x) %iin% c(".id", ".tbl", "FIELD", "VALUE")
)
tails <- ss_(x, x$.head %==% 0L, names(x) %!iin% c(".head"))
