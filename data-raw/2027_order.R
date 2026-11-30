library(tibble)

x <- process_order()

# usethis::use_data(pcs_order, overwrite = TRUE)

# data transformation -----------------------------------------------------

c_ <- ss_(x, x$valid %==% 1L, colnames(x) %!iin% c("order", "valid"))
c_ <- av_(c_, order = collapse::seq_row(c_))

t_range <- ss_(c_, col = 1:2) |>
  collapse::rsplit(~table) |>
  purrr::map(collapse::frange) |>
  collapse::unlist2d() |>
  collapse::qTBL() |>
  name_(c("table", "start", "end"))

t_ <- ss_(x, x$valid %==% 0L, colnames(x) %!iin% c("order", "valid"))
t_ <- av_(t_, size = count_(c_$table)$count)
t_ <- collapse::join(t_, t_range, on = c("table")) |>
  collapse::colorderv(
    c("table", "code", "description", "start", "end", "size")
  )

# table
# y <- ss_(x, x$valid %==% 0L, colnames(x) %!=% "valid")
# collapse::setrename(y, order = "start", code = "table")
# y <- av_(y, end = cheapr::lag_(y$start, -1L) - 1L)
# y$end <- ifelse_(isna_(y$end), collapse::fmax(x$order), y$end)
# y <- av_(y, codes = y$end - y$start)
# y <- collapse::colorderv(y, c("start", "end", "codes", "table"))
# y

# system
s_ <- ss_(x, x$valid %==% 0L, colnames(x) %!iin% c("valid", "order"))
gv_(s_, "description") <- purrr::map2_chr(
  s_$description,
  stringr::str_locate(s_$description, ",(?=[^,]*$)")[, 1L],
  function(x, i) substr(x, 1L, i - 1L)
)
s_$code <- substr(s_$code, 1, 2)
s_$system <- vctrs::vec_identify_runs(s_$code)

s_range <- ss_(s_, col = c(1, 4)) |>
  collapse::rsplit(~system) |>
  purrr::map(collapse::frange) |>
  collapse::unlist2d() |>
  collapse::qTBL() |>
  name_(c("system", "start", "end"))

s_range$system <- as.integer(s_range$system)
s_range$size <- count_(s_$system)$count

s_ <- cheapr::col_c(
  s_range,
  ss_(s_, col = c("code", "description")) |>
    funique_()
) |>
  collapse::colorderv(
    c("system", "code", "description", "start", "end", "size")
  )

list(systems = s_, tables = t_, codes = c_)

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
o <- ss_(o, col = colnames(o) %!=% "code")
o <- collapse::gby(o, section) |>
  collapse::mtt(
    start = collapse::fmin(start),
    end = collapse::fmax(end)
  ) |>
  collapse::fungroup()
o <- av_(o, codes = o$end - o$start)
o <- funique_(o, cols = c("start", "end", "section"))
o <- collapse::colorderv(
  o,
  c("start", "end", "codes", "section", "description")
)


y |> print(n = 200) # table
s |> print(n = 200) # system
o |> print(n = 200) # section
ss_(x, grep("^X", x$code)) |>
  # tail() |>
  head()
