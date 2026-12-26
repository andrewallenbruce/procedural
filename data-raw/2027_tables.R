library(tibble)
# o <- process_order()
x <- tables_file()

SECTION <- ss_(x$Sections, x$Sections$code == "1")
SYSTEM <- ss_(x$Systems, x$Systems$id %iin% SECTION$start:SECTION$end)
SYSTEM <- ss_(SYSTEM, SYSTEM$code %==% "0")
TABLE <- ss_(x$Tables, x$Tables$id %iin% SYSTEM$start:SYSTEM$end)
TABLE <- ss_(TABLE, TABLE$code %==% "A")
ROW <- ss_(r, r$table %iin% TABLE$id)
ROW <- ss_(ROW, ROW$code %==% "0")
CELLS <- ss_(c, c$table %iin% ROW$table)
# use_data ----------------------------------------------------------------
x$Tables
r <- ss_(x$Rows, x$Rows$pos %==% 4L, names(x$Rows) %!=% "cell")
av_(r, id = irow_(r))

c <- ss_(x$Rows, x$Rows$pos %!=% 4L, names(x$Rows) %!=% "cell")

usethis::use_data(pcs_tables, overwrite = TRUE)

z <- x$Rows
z <- collapse::group_by_vars(z, "table") |>
  collapse::mtt(row = csum_(source == "pcsRow/@codes")) |>
  collapse::fungroup() |>
  collapse::sbt(!field %in% c("codes", "values")) |>
  gv_(c("table", "row", "field", "value", "source"))

z <- av_(z, AXIS = fill_if_(z$field == "pos", z$value))
z <- ss_(z, z$field %!=% "pos")
z <- av_(z, title = fill_if_(z$field == "title", z$value))
z <- ss_(z, z$field %!=% "title")
z <- av_(z, code = if_(z$field == "code", z$value, NA))
z <- av_(z, label = lead_if_(z$field == "value", z$value))
z <- ss_(z, whichnotNA_(z$code))
collapse::setrename(z, AXIS = "pos")
collapse::settfmv(z, "pos", as.integer)
z

z |>
  collapse::group_by_vars("table", "row") |>
  collapse::mtt(
    cell = lead_(csum_(source == "pcsRow/axis/@values"))
  ) |>
  collapse::fungroup() |>
  gv_(c("id", "table", "row", "cell", "field", "value"))
