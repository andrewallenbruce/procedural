library(tibble)
x <- process_index()
x$NONE <- rbind_(x$NONE, x$L1) |> rorder_(c("row", "entry", "letter"))
x$L1 <- NULL
x
# data transformation -----------------------------------------------------
x <- av_(x$L2, L1 = csum_(x$L2$level == 1L))
i <- count_(x$L1)
i <- uniq_(ss_(i, i$count > 1L)$key)
x1 <- L1_(ss_(
  x,
  x$L1 %!iin% i,
  c("row", "entry", "letter", "lid", "tag", "value", "term")
))

x2 <- ss_(x, x$L1 %iin% i)

x2 <- av_(
  x2,
  prevalue = fill_(if_(
    x2$level == 1L,
    x2$value,
    NA_character_
  )),
  where = "end"
)

x2 <- L1_(ss_(x2, x2$level %!=% 1L))

gv_(x2, "value") <- p_(x2$prevalue, ", ", x2$value)

x2 <- ss_(
  x2,
  col = c("row", "entry", "letter", "tag", "value", "term")
)

rbind_(x1, x2, fill_in = TRUE) |>
  corder_(c(
    "row",
    "entry",
    "letter",
    "tag",
    "value",
    "term",
    "code"
  )) |>
  rorder_(c("row", "entry", "letter")) |>
  print(n = 200)

## Simple Example: letter == "3" -------------------------------------------
x3 <- av_(
  x$`3`,
  entry = csum_(x$`3`$source == "mainTerm/title"),
  term = if_(
    x$`3`$source == "mainTerm/title",
    x$`3`$value,
    NA_character_
  ) |>
    fill_(),
  pos = "front"
)
x3 <- ss_(x3, x3$source %!=% "mainTerm/title", c(1L, 3L, 2L, 5:6))

## Level Example: letter == "G" --------------------------------------------
xG <- av_(
  x$G,
  entry = csum_(x$G$source == "mainTerm/title"),
  term = if_(
    x$G$source == "mainTerm/title",
    x$G$value,
    NA_character_
  ) |>
    fill_()
)

xG <- ss_(xG, xG$source %!=% "mainTerm/title", c(3L, 1L, 2L, 5:7))
# collapse::ss(xG, xG$field %==% "level") |> _$value |> cheapr::unique_()

# Split Entries with and without levels -----------------------------------
has_level <- ss_(xG, xG$field %==% "level") |>
  _$entry |>
  uniq_()
xG_level <- ss_(xG, xG$entry %iin% has_level)
ss_(xG_level, xG_level$value %==% "2")
ss_(xG_level, xG_level$entry %iin% c(67L, 103L)) |> print(n = Inf)
xG <- ss_(xG, xG$entry %!iin% has_level)
uniq_(xG_level$field)
xG_level |> print(n = 100)

# use_data ----------------------------------------------------------------

usethis::use_data(pcs_index, overwrite = TRUE)
