library(tibble)
x <- Process_Tables()

SECTION <- ss_(x$Sections, x$Sections$code == "1")
SYSTEM <- ss_(x$Systems, x$Systems$id %iin% SECTION$start:SECTION$end)
SYSTEM <- ss_(SYSTEM, SYSTEM$code %==% "0")
TABLE <- ss_(x$Tables, x$Tables$id %iin% SYSTEM$start:SYSTEM$end)
TABLE <- ss_(TABLE, TABLE$code %==% "A")
ROW <- ss_(r, r$table %iin% TABLE$id)
ROW <- ss_(ROW, ROW$code %==% "0")
CELLS <- ss_(c, c$table %iin% ROW$table)

# use_data ----------------------------------------------------------------
x <- Process_Sections()
collapse::setrename(x, systems = "N")
SECTION <- gv_(x, c("code", "label", "start", "end", "N"))
usethis::use_data(SECTION, overwrite = TRUE)

x <- Process_Systems()
x <- av_(x, section = substr(x$system, 1L, 1L))
collapse::setrename(x, tables = "N")
SYSTEM <- gv_(x, c("section", "title", "code", "label", "start", "end", "N"))
usethis::use_data(SYSTEM, overwrite = TRUE)
