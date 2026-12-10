library(tibble)
# Section("X")@child

o <- process_order()
o <- collapse::qTBL(cheapr::fast_df(row = uniq_(substr(o$code$code, 1L, 4L))))
o <- av_(o, id = irow_(o)) |> uniq_()


x <- process_tables()$Rows
x <- ss_(x, x$axis %==% 4L, c("table", "axis", "title", "code", "value")) |>
  uniq_()
x <- join_(av_(x, id = irow_(x)), o, on = "id") |>
  gv_(c("id", "axis", "title", "row", "code", "value"))
collapse::setrename(x, value = "label")

h <- av_(x, eq = substr(x$row, 4L, 4L) == x$code)
ss_(h, 200:215)
print(x, n = 100L)

n_ <- ss_(x$Rows, x$Rows$axis %==% 4L, c("table"))
h <- av_(h, rows = count_(n_$table)$count)

h <- av_(h, start = csum_(c_(1L, h$rows))[irow_(h)])
h <- av_(h, end = lead_(h$start) - 1L) |>
  corder_(c(
    "id",
    "axis",
    "title",
    "table",
    "code",
    "label",
    "start",
    "end",
    "rows"
  ))

i <- nrow_(h)

h$end[i] <- h$start[i] + h$rows[i] - 1L

print(h, n = Inf)

# use_data ----------------------------------------------------------------

usethis::use_data(pcs_tables, overwrite = TRUE)

x <- av_(x, row = csum_(cheapr::lag_(x$axis == 3L, fill = 0L))) |>
  print(n = 100)
ss_(x, x$table == 1) |> print(n = 100)
x |>
  collapse::gby(table) |>
  collapse::mtt(row = collapse::ffirst(isrow)) |>
  print(n = 100)
