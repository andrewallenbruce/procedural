library(tibble)
o <- process_order()
x <- tables_file()

# use_data ----------------------------------------------------------------
o$Rows
o$Cells
x$Rows
ss_(x$Rows, x$Rows$pos %==% 4L, names(x$Rows) %!=% "table") |> uniq_()

usethis::use_data(pcs_tables, overwrite = TRUE)


x <- x$Rows
v <- ss_(x, x$field == "pos" & x$value == "4")
v <- ss_(x, x$id %iin% sort.int(c(v$id + 1L, v$id + 2L)))
ss_(x, x$field %==% "title")$value |> uniq_()
multi_id <- ss_(vv, as.integer(vv$value) > 1L)$id
ss_(x, x$id %iin% c(multi_id - 1L, multi_id, multi_id + 1L)) |>
  print(n = 100)
