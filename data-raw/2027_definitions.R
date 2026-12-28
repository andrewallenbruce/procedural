# s <- gv_(definitions_file(), c("section", "pos", "title", "label", "field")) |>
s <- definitions_file() |> uniq_() |> collapse::rsplit(~pos)

# Operation
t <- gv_(Process_Tables(), c("pos", "title", "table", "code", "label"))
t <- av_(t, section = substr(t$table, 1L, 1L))
gv_(t, "table") <- NULL
s$`3` <- join_(s$`3`, t) |> uniq_()

t <- ss_(Process_Tables(), col = 1:8)
t <- av_(t, section = substr(t$table, 1L, 1L))

# Body Part
r <- gv_(Process_Rows(), c("table", "pos", "title", "code", "label"))
r <- join_(
  uniq_(ss_(r, r$pos %==% 4L)),
  gv_(t, c("section", "id")),
  on = c("table" = "id")
) |>
  gv_(c("section", "pos", "title", "code", "label")) |>
  uniq_()

s$`4` <- join_(s$`4`, r)

# Approach
r <- gv_(Process_Rows(), c("table", "pos", "title", "code", "label"))
r <- join_(
  uniq_(ss_(r, r$pos %==% 5L)),
  gv_(t, c("section", "id")),
  on = c("table" = "id")
) |>
  gv_(c("section", "pos", "title", "code", "label")) |>
  uniq_()

s$`5` <- join_(s$`5`, r)

# Devices
device_aggregation_file()

r <- gv_(Process_Rows(), c("table", "pos", "title", "code", "label"))
r <- join_(
  uniq_(ss_(r, r$pos %==% 6L)),
  gv_(t, c("section", "id")),
  on = c("table" = "id")
) |>
  gv_(c("section", "pos", "title", "code", "label")) |>
  uniq_()

s$`6` <- join_(s$`6`, r)
ss_(s$`6`, cheapr::which_not_na(s$`6`$pos))
ss_(s$`6`, cheapr::which_na(s$`6`$pos)) |> str()

# table_definition --------------------------------------------------------

# start with the parsed 2027 tables XML file
x <- load_parquet("tables")
gv_(x, c("record_index", "entity_index")) <- NULL
gv_(x, "field") <- cheapr::val_match(
  x$field,
  "label/code" ~ "code",
  "pos" ~ "axis",
  .default = x$field
)
x |> print(n = 100)
av_(x, table = csum_(x$field))
x <- ss_(x, x$table %iin% uniq_(ss_(x, x$field %==% "definition")$table))
x <- ss_(
  x,
  intersect(x$entity %==% "axis", x$field %!iin% c("values", "title")),
  c("table", "field", "value")
)

extract_field <- function(x, name) {
  x <- ss_(x, x$field %==% name, -2L)
  collapse::setrename(x, value = name, .nse = FALSE)
  return(x)
}

tbl_def <- cheapr::col_c(
  extract_field(x, "axis"),
  code = extract_field(x, "code")$code,
  label = extract_field(x, "label")$label
) |>
  collapse::qTBL()

collapse::join(tbl_def, extract_field(x, "definition"), on = "table")

pcs_order_data <- procedural::pcs_order
pcs_index_data <- procedural::pcs_index
pcs_definitions_data <- procedural::pcs_definitions
pcs_explanations_data <- procedural::pcs_explanations
pcs_includes_data <- procedural::pcs_includes
pcs_tables_data <- procedural::pcs_tables
usethis::use_data(pcs_tables_data, overwrite = TRUE)
