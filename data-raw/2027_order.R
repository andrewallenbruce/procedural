# usethis::use_data(pcs_order, overwrite = TRUE)
library(tibble)

split_order <- \() {
  collapse::rsplit(process_order(), ~valid) |>
    name_(c("table", "code")) |>
    purrr::map(\(x) gv_(x, c("table", "code", "description")))
}

x <- split_order()
# codes
cds_ <- av_(x$code, order = collapse::seq_row(x$code))

# table
tab_ <- join_(
  av_(x$table, codes = count_(cds_$table)$count),
  ss_(cds_, col = c("order", "table")) |>
    collapse::rsplit(~table) |>
    purrr::map(collapse::frange) |>
    collapse::unlist2d() |>
    collapse::qTBL() |>
    name_(c("table", "start", "end")),
  on = "table"
) |>
  collapse::colorderv(
    c("table", "code", "description", "start", "end", "codes")
  )

# system
s_ <- x$table
gv_(s_, "code") <- substr(s_$code, 1L, 2L)
s_ <- av_(s_, system = vctrs::vec_identify_runs(s_$code))
s_range <- ss_(s_, col = c("system", "table")) |>
  collapse::rsplit(~system) |>
  purrr::map(collapse::frange) |>
  collapse::unlist2d() |>
  collapse::qTBL() |>
  name_(c("system", "start", "end"))

gv_(s_range, "system") <- as.integer(s_range$system)

sys_ <- av_(
  s_range,
  code = funique_(s_$code),
  tables = count_(s_$system)$count
) |>
  collapse::colorderv(c("system", "code", "start", "end", "tables"))

# section
sec_ <- x$table
gv_(sec_, "code") <- substr(sec_$code, 1L, 1L)
sec_ <- av_(
  sec_,
  section = substr(o$code, 1L, 1L),
  end = cheapr::lag_(o$start, -1L) - 1L
)
o <- ss_(o, col = colnames(o) %!iin% c("code", "description"))
o <- collapse::gby(o, section) |>
  collapse::mtt(
    start = collapse::fmin(start),
    end = collapse::fmax(end)
  ) |>
  collapse::fungroup()
o <- av_(o, size = o$end - o$start)
o <- funique_(o, cols = c("start", "end", "section"))
sec_ <- collapse::colorderv(
  o,
  c("section", "start", "end", "size")
)

list(
  sections = sec_,
  systems = sys_,
  tables = tab_,
  codes = cds_
)
