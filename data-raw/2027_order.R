# usethis::use_data(pcs_order, overwrite = TRUE)

library(tibble)
o <- process_order()

x <- ss_(
  o$Sections,
  o$Sections$section %==% "0",
  c("start", "end")
) |>
  un_()

ss_(o$Systems, o$Systems$id %iin% cheapr::seq_(x[1], x[2]))
