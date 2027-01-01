library(tibble)
# use_data ----------------------------------------------------------------
x <- Process_Sections()
collapse::setrename(x, systems = "N")
SECTION <- gv_(x, c("code", "label", "N"))
usethis::use_data(SECTION, overwrite = TRUE)

x <- Process_Systems()
x <- av_(x, section = substr(x$system, 1L, 1L))
collapse::setrename(x, tables = "N")
SYSTEM <- gv_(x, c("section", "title", "code", "label", "N"))
usethis::use_data(SYSTEM, overwrite = TRUE)

x <- Process_Tables()
y <- Process_Rows()

collapse::setrename(y, id = "table")
ROW <- join_(y, gv_(x, c("id", "table"))) |>
  gv_(c("table", "row", "pos", "title", "code", "label"))
usethis::use_data(ROW, overwrite = TRUE)

collapse::setrename(x, rows = "N")
x <- av_(x, system = substr(x$table, 1, 2))
TABLE <- gv_(x, c("system", "description", "title", "code", "label", "N"))
usethis::use_data(TABLE, overwrite = TRUE)
