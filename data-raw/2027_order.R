# usethis::use_data(pcs_order, overwrite = TRUE)
library(tibble)
x <- split_order()
x$system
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
