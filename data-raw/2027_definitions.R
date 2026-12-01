library(tibble)

# definitions -------------------------------------------------------------

x <- process_definitions()
usethis::use_data(pcs_definitions, overwrite = TRUE)


# explanations ------------------------------------------------------------

x <- process_explanation()
usethis::use_data(pcs_explanations, overwrite = TRUE)


# includes ----------------------------------------------------------------

x <- process_includes()
usethis::use_data(pcs_includes, overwrite = TRUE)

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
x <- ss_(x, x$table %iin% funique_(ss_(x, x$field %==% "definition")$table))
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

usethis::use_data(tables_definition, overwrite = TRUE)
