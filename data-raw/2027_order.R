# usethis::use_data(pcs_order, overwrite = TRUE)

library(tibble)

x <- process_order()

init_valid <- \(x) {
  ss_(x, x$valid %==% 1L, cols_(x, c("order", "valid"), TRUE))
}
init_invalid <- \(x) {
  ss_(x, x$valid %==% 0L, cols_(x, c("order", "valid"), TRUE))
}

# codes
cds_ <- init_valid(x)
cds_ <- av_(cds_, order = collapse::seq_row(cds_))

# table
tab_ <- join_(
  av_(init_invalid(x), size = count_(cds_$table)$count),
  ss_(cds_, col = c("order", "table")) |>
    collapse::rsplit(~table) |>
    purrr::map(collapse::frange) |>
    collapse::unlist2d() |>
    collapse::qTBL() |>
    name_(c("table", "start", "end")),
  on = "table"
) |>
  collapse::colorderv(
    c("table", "code", "description", "start", "end", "size")
  )

# system
s_ <- init_invalid(x)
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
  size = count_(s_$system)$count
) |>
  collapse::colorderv(c("system", "code", "start", "end", "size"))

# section
o <- ss_(x, x$valid %==% 0L, colnames(x) %!=% "valid")
collapse::setrename(o, order = "start")
o <- av_(
  o,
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
