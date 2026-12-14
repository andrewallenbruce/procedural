#    entry letter term                            act   value                      code
#  * <int> <chr>  <chr>                           <chr> <chr>                      <chr>
#  1     2 3      3M(tm) V.A.C.(R) Therapy System See   Activities of Daily Living F08
#  2     6 A      Abdominohysterectomy            See   Resection, Uterus          0UT9
#  3    28 A      Achillorrhaphy                  See   Repair, Tendons            0LQ
#  4    38 A      Activa PC neurostimulator       Use   Stimulator Generator, Mult 0JH
#  5    39 A      Activa RC neurostimulator       Use   Stimulator Generator, Mult 0JH
#  6    40 A      Activa SC neurostimulator       Use   Stimulator Generator, Sing 0JH
#  7    52 A      Adenoidotomy                    See   Drainage, Adenoids         0C9Q
#  8    57 A      Adrenalorrhaphy                 See   Repair, Endocrine System   0GQ
#  9    58 A      Adrenalotomy                    See   Drainage, Endocrine System 0G9
# 10    60 A      Advisa (MRI)                    Use   Pacemaker, Dual Chamber in 0JH

library(tibble)
x <- process_index()
# ss_(x$L1, x$L1$tag %!iin% c("See", "Use", "Title"))
x$L1 <- av_(
  x$L1,
  tag2 = lead_(if_(
    x$L1$tag %!in_% c("Use", "See", "Title"),
    x$L1$tag,
    NA_character_
  )),
  code = lead_(if_(
    x$L1$tag %!in_% c("Use", "See", "Title"),
    x$L1$value,
    NA_character_
  )),
  where = "end"
)
x$L1 <- ss_(x$L1, whichnotNA_(x$L1$code))
gv_(x$L1, "tag") <- p_(x$L1$tag, ":", x$L1$tag2)
x$L1 <- rorder_(x$L1, c("row", "entry", "letter", "lid"))
gv_(x$L1, c("tag2", "lid")) <- NULL
x$NONE <- rbind_(x$NONE, x$L1) |> rorder_(c("row", "entry", "letter"))
x$L1 <- NULL
x
# collapse::qtable(x$L1$entry, x$L1$lid)
# count_(x$L1$lid)
# count_(x$L1$entry)
# data transformation -----------------------------------------------------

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
