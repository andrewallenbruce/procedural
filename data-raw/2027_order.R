# usethis::use_data(pcs_order, overwrite = TRUE)

library(tibble)

o <- process_order()
o$section
o$system
x <- process_tables2()
x$Tables

s <- uniq_(ss_(
  x$Tables,
  x$Tables$axis %iin% 1:2,
  c("axis", "title", "code", "label")
))

s <- av_(s, section = fill_(if_(s$title == "Section", s$code, NA_character_)))
s <- av_(s, id = runs_(s$section))
s <- ss_(s, s$axis %!=% 1L)
s <- av_(s, system = p_(s$section, s$code))
ss_(o$system, 1:118) |> print(n = 118)

s$system
o$system$system
