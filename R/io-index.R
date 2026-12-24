#' @noRd
process_index <- function() {
  x <- index_file()
  x <- cheapr::list_combine(list(NONE = index_none(x)), index_levels(x))
  x$NONE <- rbind_(x$NONE, x$L1) |> rorder_(c("row", "entry", "letter"))
  x$L1 <- NULL
  return(x)
}

#' @noRd
index_file <- function() {
  x <- load_parquet("index", c("entity", "field", "value", "source"))
  # create letter/entry/term columns ----------------------------------------
  x <- av_(
    x,
    letter = fill_(if_(x$entity == "letter", x$value, NA)),
    entry = csum_(x$source == "mainTerm/title"),
    term = fill_(if_(x$source == "mainTerm/title", x$value, NA)),
    level = as.integer(if_(x$field == "level", x$value, NA))
  )

  # filter rows/remove column -----------------------------------------------
  x <- ss_(
    x,
    isect_(x$entity %!=% "letter", x$source %!=% "mainTerm/title"),
    names(x) %!=% "entity"
  )

  av_(x, row = irow_(x)) |>
    collapse::group_by_vars("entry") |>
    collapse::mtt(
      level = fill_(level),
      lid = csum_(field == "level"),
      lid = if_(isna_(level), NA_integer_, lid)
    ) |>
    collapse::fungroup() |>
    gv_(c(
      "row",
      "entry",
      "letter",
      "level",
      "lid",
      "field",
      "value",
      "term"
    ))
}

#' @noRd
index_none <- function(x) {
  x <- ss_(
    x,
    isect_(whichNA_(x$level), whichNA_(x$lid)),
    names(x) %!iin% c("level", "lid")
  )

  collapse::setrename(x, field = "tag")

  gv_(x, "tag") <- cap_(
    cheapr::val_match(
      x$tag,
      "see/tab" ~ "table",
      "see/codes" ~ "row",
      "use/tab" ~ "table",
      "use/codes" ~ "row",
      .default = x$tag
    )
  )

  i <- count_(x$entry)
  i <- uniq_(ss_(i, i$count > 1L)$key)
  m <- ss_(x, x$entry %iin% i)
  x <- ss_(x, x$entry %!iin% i)

  m <- av_(
    m,
    tag2 = lead_(if_(
      m$tag %!in_% c("Use", "See"),
      m$tag,
      NA_character_
    )),
    code = lead_(if_(
      m$tag %!in_% c("Use", "See"),
      m$value,
      NA_character_
    ))
  )

  m <- ss_(m, whichnotNA_(m$code))

  gv_(m, "tag") <- p_(m$tag, ":", m$tag2)
  gv_(m, "tag2") <- NULL

  rbind_(x, m, fill_in = TRUE) |>
    rorder_(c("row", "entry", "letter"))
}

#' @noRd
entry_ <- function(x, l) {
  uniq_(ss_(x, x$level %==% l)$entry)
}

#' @noRd
tag_ <- function(x) {
  collapse::setrename(x, field = "tag")
  ss_(x, x$tag %!=% "Level")
}

#' @noRd
index_levels <- function(x) {
  x <- ss_(
    x,
    isect_(
      whichnotNA_(x$level),
      whichnotNA_(x$lid)
    )
  )

  gv_(x, "field") <- cap_(
    cheapr::val_match(
      x$field,
      "codes" ~ "Row",
      "see/tab" ~ "Table",
      "see/codes" ~ "Row",
      "use/tab" ~ "Table",
      "use/codes" ~ "Row",
      .default = x$field
    )
  )

  i <- entry_(x, 4L)
  L4 <- tag_(ss_(x, x$entry %iin% i))
  N4 <- ss_(x, x$entry %!iin% i)

  i <- entry_(N4, 3L)
  L3 <- tag_(ss_(N4, N4$entry %iin% i))
  N3 <- ss_(N4, N4$entry %!iin% i)

  i <- entry_(N3, 2L)
  L2 <- tag_(ss_(N3, N3$entry %iin% i))
  N2 <- ss_(N3, N3$entry %!iin% i)

  L1 <- tag_(
    ss_(
      N2,
      N2$entry %iin% entry_(N2, 1L),
      names(L2) %!=% "level"
    )
  )

  list(
    L1 = index_L1_(L1),
    L2 = L2,
    L3 = L3,
    L4 = L4
  )
}

#' @noRd
index_L1_ <- function(x) {
  x <- av_(
    x,
    tag2 = lead_(if_(
      x$tag %!in_% c("Use", "See", "Title"),
      x$tag,
      NA_character_
    )),
    code = lead_(if_(
      x$tag %!in_% c("Use", "See", "Title"),
      x$value,
      NA_character_
    )),
    where = "end"
  )
  x <- ss_(x, whichnotNA_(x$code))
  gv_(x, "tag") <- p_(x$tag, ":", x$tag2)
  x <- rorder_(x, c("row", "entry", "letter", "lid"))
  gv_(x, c("tag2", "lid")) <- NULL
  return(x)
}

#' @noRd
index_L2_ <- function(x) {
  x <- av_(x$L2, L1 = csum_(x$L2$level == 1L))
  i <- count_(x$L1)
  i <- uniq_(ss_(i, i$count > 1L)$key)
  x1 <- index_L1_(ss_(
    x,
    x$L1 %!iin% i,
    c("row", "entry", "letter", "lid", "tag", "value", "term")
  ))

  x2 <- ss_(x, x$L1 %iin% i)
  x2 <- av_(
    x2,
    prevalue = fill_if_(x2$level == 1L, x2$value),
    where = "end"
  )

  x2 <- index_L1_(ss_(x2, x2$level %!=% 1L))

  gv_(x2, "value") <- p_(x2$prevalue, ", ", x2$value)

  x2 <- gv_(x2, c("row", "entry", "letter", "tag", "value", "term"))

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
    rorder_(c("row", "entry", "letter"))
}
