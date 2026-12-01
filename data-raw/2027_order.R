# usethis::use_data(pcs_order, overwrite = TRUE)

library(tibble)

x <- process_order()

init_valid <- \(x) {
  ss_(x, x$valid %==% 1L, colnames(x) %!iin% c("order", "valid"))
}
init_invalid <- \(x) {
  ss_(x, x$valid %==% 0L, colnames(x) %!iin% c("order", "valid"))
}

# table
c_ <- init_valid(x)
c_ <- av_(c_, order = collapse::seq_row(c_))

tab_ <- collapse::join(
  av_(init_invalid(x), size = count_(c_$table)$count),
  ss_(c_, col = c("order", "table")) |>
    collapse::rsplit(~table) |>
    purrr::map(collapse::frange) |>
    collapse::unlist2d() |>
    collapse::qTBL() |>
    name_(c("table", "start", "end")),
  on = c("table")
) |>
  collapse::colorderv(
    c("table", "code", "description", "start", "end", "size")
  )

# y <- ss_(x, x$valid %==% 0L, colnames(x) %!=% "valid")
# collapse::setrename(y, order = "start", code = "table")
# y <- av_(y, end = cheapr::lag_(y$start, -1L) - 1L)
# y$end <- ifelse_(isna_(y$end), collapse::fmax(x$order), y$end)
# y <- av_(y, codes = y$end - y$start)
# y <- collapse::colorderv(y, c("start", "end", "codes", "table"))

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


# s <- av_(s, system = substr(s$code, 1L, 2L)) |>
#   collapse::gby(system) |>
#   collapse::mtt(
#     start = collapse::fmin(table),
#     end = collapse::fmax(table)
#   ) |>
#   collapse::fungroup() |>
#   collapse::colorderv(c("start", "end", "system", "description"))
#
# collapse::gvr(s, "^tab_") <- NULL
# s <- funique_(s, cols = c("start", "end", "system"))
# s <- av_(s, codes = s$end - s$start)
# s <- collapse::colorderv(s, c("start", "end", "codes", "system", "description"))
# s$codes <- ifelse_(s$codes == 0L, 1L, s$codes)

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
o <- collapse::colorderv(
  o,
  c("section", "start", "end", "size")
)

list(
  sections = o,
  systems = sys_,
  tables = tab_,
  codes = c_
)


# system description
n_comma <- fast.string::fcount(
  ", ",
  s_$description,
  fixed = TRUE,
  nthreads = 4L
)
fast.string::fstrsplit(s_$description, ", ", fixed = TRUE)
to_rm <- fast.string::fsplit_field(
  s_$description,
  ", ",
  -1L,
  fixed = TRUE,
  nthreads = 4L
) |>
  cheapr::unique_()
fast.string::gsub_all(
  to_rm,
  rep.int("", length(to_rm)),
  s_$description,
  fixed = TRUE
)

purrr::map2_chr(
  s_$description,
  stringr::str_locate(s_$description, ",(?=[^,]*$)")[, 1L],
  function(x, i) substr(x, 1L, i - 1L)
)
