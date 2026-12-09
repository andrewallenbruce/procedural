library(tibble)
# Section("X")@child

x <- process_tables()

# use_data ----------------------------------------------------------------

usethis::use_data(pcs_tables, overwrite = TRUE)

x <- av_(x, row = csum_(cheapr::lag_(x$axis == 3L, fill = 0L))) |>
  print(n = 100)
ss_(x, x$table == 1) |> print(n = 100)
x |>
  collapse::gby(table) |>
  collapse::mtt(row = collapse::ffirst(isrow)) |>
  print(n = 100)
