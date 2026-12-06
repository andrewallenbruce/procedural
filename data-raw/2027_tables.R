library(tibble)

# Section("X")@child

x <- process_tables2()
ss_(
  x$Tables,
  x$Tables$axis %iin% 1,
  colmatch(x$Tables, c("axis", "title", "code", "label"))
) |>
  funique_()
ss_(
  x$Tables,
  x$Tables$axis %iin% 2,
  colmatch(x$Tables, c("axis", "title", "code", "label"))
) |>
  funique_()

ss_(x$Rows, x$Rows$table == 1L) |> collapse::rsplit(~row)
ss_(x$Rows, x$Rows$table == 1L & x$Rows$row == 3L)
# ss_(x$Rows, x$Rows$axis == 4L) |> collapse::fcount(table, name = "rows")

sec <- funique_(ss_(
  x$Tables,
  x$Tables$axis %==% 1L,
  colmatch(x$Tables, c("axis", "title", "code", "label"))
))
av_(sec) <- name_(list(collapse::seq_row(sec)), "id")

sys <- funique_(ss_(
  x$Tables,
  x$Tables$axis %iin% 1:2,
  colmatch(x$Tables, c("axis", "title", "code", "label"))
))
av_(sys) <- name_(list(fill_(if_(sys$axis == 1L, sys$code, NA))), "section")
av_(sys) <- name_(list(vctrs::vec_identify_runs(sys$section)), "id")
sys <- ss_(sys, sys$axis %!=% 1L)
av_(sys) <- name_(list(collapse::seq_row(sys)), "sysid")
sys <- sys |>
  collapse::gby(id) |>
  collapse::mtt(
    start = collapse::fmin(sysid),
    end = collapse::fmax(sysid)
  ) |>
  collapse::fungroup() |>
  collapse::colorderv(c("start", "end"))

sec

sys <- funique_(ss_(
  sys,
  col = colmatch(sys, c("start", "end", "id", "section"))
))

sec <- av_(
  sec,
  section = if_(sec$axis == 1L, sec$code, NA) |> lag_(),
  system = if_(sec$axis == 2L, sec$code, NA)
)

sec <- ss_(
  x,
  x$axis %iin% 1L,
  colnames(x) %!iin% c("axis", "title", "table")
) |>
  funique_()
sec <- av_(sec, section = collapse::seq_row(sec))

sys <- funique_(ss_(x$Tables, x$Tables$axis %iin% 1:2))
sys <- av_(
  sys,
  section = if_(sys$axis == 1L, sys$code, NA) |> cheapr::lag_(),
  system = if_(sys$axis == 2L, sys$code, NA)
)
sys <- ss_(
  sys,
  sys$axis %!=% 1L,
  colnames(sys) %!iin% c("axis", "label", "code")
)

av_(sys, system = csum_(sys$axis == 2L))

sys <- ss_(sys, sys$axis %!=% 1L, colnames(sys) %!iin% c("axis"))
sys


tbl <- funique_(ss_(
  x$Tables,
  x$Tables$axis %iin% 1:3,
  colnames(x) %!iin% c("title", "table")
))

tbl <- av_(
  tbl,
  section = csum_(tbl$axis == 1L),
  system = csum_(tbl$axis == 2L),
  table = csum_(tbl$axis == 3L)
)

tbl <- ss_(tbl, tbl$axis %!iin% 1:2, colnames(tbl) %!iin% c("axis"))
tbl

rows <- funique_(ss_(
  x,
  x$axis %iin% 1:4,
  colnames(x) %!iin% c("title", "table")
))

rows <- av_(
  rows,
  section = csum_(rows$axis == 1L),
  system = csum_(rows$axis == 2L),
  table = csum_(rows$axis == 3L),
  row = csum_(rows$axis == 4L)
)

rows <- ss_(rows, rows$axis %!iin% 1:3, colnames(rows) %!iin% c("axis"))
rows

list(
  sections = sec,
  systems = sys,
  tables = tbl,
  rows = rows
)

# use_data ----------------------------------------------------------------

usethis::use_data(pcs_tables, overwrite = TRUE)

x <- av_(x, row = csum_(cheapr::lag_(x$axis == 3L, fill = 0L))) |>
  print(n = 100)
ss_(x, x$table == 1) |> print(n = 100)
x |>
  collapse::gby(table) |>
  collapse::mtt(row = collapse::ffirst(isrow)) |>
  print(n = 100)
