library(tibble)
o <- process_order()
x <- tables_file()

# use_data ----------------------------------------------------------------

usethis::use_data(pcs_tables, overwrite = TRUE)
