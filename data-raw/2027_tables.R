library(tibble)

# data rectangling --------------------------------------------------------

x <- process_tables(TRUE)
ss_(x, x$axis %iin% 0)
ss_(x, x$axis %iin% 1:3)
ss_(x, x$axis %!iin% 0:3) |>
  rorderv_(c("table", "axis")) |>
  funique_()

# use_data ----------------------------------------------------------------

usethis::use_data(pcs_tables, overwrite = TRUE)

x <- av_(x, row = csum_(cheapr::lag_(x$axis == 3L, fill = 0L))) |>
  print(n = 100)
ss_(x, x$table == 1) |> print(n = 100)
x |>
  collapse::gby(table) |>
  collapse::mtt(row = collapse::ffirst(isrow)) |>
  print(n = 100)
