library(tibble)
# Section("X")@child

x <- process_tables()

sec <- uniq_(ss_(
  x$Tables,
  x$Tables$axis %==% 1L,
  c("axis", "title", "code", "label")
))

s <- ss_(
  x$Tables,
  x$Tables$axis %iin% 1:2,
  c("axis", "title", "code", "label")
)
s <- av_(s, section = fill_(if_(s$axis == 1L, s$code, NA_character_)))
s <- av_(s, ss = p_(s$section, s$code))

sys <- ss_(s, s$axis %!=% 1L) |> uniq_()
sys <- av_(sys, id = runs_(sys$section))

sec <- collapse::qTBL(
  cheapr::col_c(
    sec,
    start = csum_(c_(1L, count_(sys$id)$count))[1:17],
    end = lead_(csum_(c_(1L, count_(sys$id)$count))[1:17], fill = 119L) - 1L,
    systems = count_(sys$id)$count
  )
)

gv_(sys, "id") <- irow_(sys)

sys |> print(n = Inf)

E <- ss_(s, x$Tables$axis %==% 2L, c("ss", "section", "code"))

av_(E, id = runs_(E$ss)) |> collapse::fcount(ss) |> print(n = Inf)

count_(s$id) |> collapse::qTBL()

s <- join_(s, sys, on = c("id", "code", "ss"))
s |> print(n = Inf)
count_(join_(s, sys, on = c("id", "code"))$id)
av_(sys, tables = count_(s$id)$count)
collapse::qTBL(
  cheapr::col_c(
    sys,
    start = csum_(c_(1L, count_(s$id)$count)),
    end = lead_(csum_(c_(1L, count_(s$id)$count))) - 1L,
    tables = count_(s$id)$count
  )
) |>
  print(n = Inf)

ss_(
  x$Tables,
  x$Tables$axis %iin% 1L,
  colmatch(x$Tables, c("axis", "title", "code", "label"))
) |>
  uniq_()
ss_(
  x$Tables,
  x$Tables$axis %iin% 2L,
  colmatch(x$Tables, c("axis", "title", "code", "label"))
) |>
  uniq_()

ss_(x$Rows, x$Rows$table %==% 1L) |> collapse::rsplit(~row)
ss_(x$Rows, x$Rows$table %==% 1L & x$Rows$row == 3L)
# ss_(x$Rows, x$Rows$axis %==% 4L) |> collapse::fcount(table, name = "rows")

sec <- uniq_(ss_(
  x$Tables,
  x$Tables$axis %==% 1L,
  colmatch(x$Tables, c("axis", "title", "code", "label"))
))
av_(sec) <- name_(list(irow_(sec)), "id")

sys <- uniq_(ss_(
  x$Tables,
  x$Tables$axis %iin% 1:2,
  colmatch(x$Tables, c("axis", "title", "code", "label"))
))
av_(sys) <- name_(list(fill_(if_(sys$axis == 1L, sys$code, NA))), "section")
av_(sys) <- name_(list(runs_(sys$section)), "id")
sys <- ss_(sys, sys$axis %!=% 1L)
av_(sys) <- name_(list(irow_(sys)), "sysid")
sys <- sys |>
  collapse::gby(id) |>
  collapse::mtt(
    start = collapse::fmin(sysid),
    end = collapse::fmax(sysid)
  ) |>
  collapse::fungroup() |>
  corder_(c("start", "end"))

sec

sys <- uniq_(ss_(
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
  uniq_()
sec <- av_(sec, section = irow_(sec))

sys <- uniq_(ss_(x$Tables, x$Tables$axis %iin% 1:2))
sys <- av_(
  sys,
  section = if_(sys$axis == 1L, sys$code, NA) |> lag_(),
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


tbl <- uniq_(ss_(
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

rows <- uniq_(ss_(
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
