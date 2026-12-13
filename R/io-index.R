#' @noRd
process_index <- function() {
  x <- index_file()
  list(none = index_none(x), level = index_levels(x))
}

#' @noRd
index_file <- function() {
  x <- gv_(load_parquet("index"), c("entity", "field", "value", "source"))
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
    collapse::gby(entry) |>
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
slicei_ <- function(x, out = FALSE) {
  what <- c("use", "see")

  x <- ss_(
    x,
    if (out) x$field %!iin% what else x$field %iin% what
  )

  gv_(x, "field") <- cap_(
    cheapr::val_match(
      x$field,
      "see/tab" ~ "table",
      "see/codes" ~ "row",
      "use/tab" ~ "table",
      "use/codes" ~ "row",
      .default = x$field
    )
  )
  return(x)
}

#' @noRd
index_none <- function(x) {
  x <- ss_(
    x,
    isect_(whichNA_(x$level), whichNA_(x$lid)),
    names(x) %!iin% c("level", "lid")
  )

  i <- count_(x$entry)
  i <- uniq_(ss_(i, i$count > 1L)$key)

  single <- ss_(x, x$entry %!iin% i)
  multi <- ss_(x, x$entry %iin% i)

  x <- rbind_(
    slicei_(single),
    slicei_(single, TRUE),
    slicei_(multi),
    slicei_(multi, TRUE)
  )

  collapse::setrename(x, field = "tag")
  rorder_(x, c("row", "letter", "entry"))
}

#' @noRd
index_levels <- function(x) {
  x <- ss_(x, isect_(whichnotNA_(x$level), whichnotNA_(x$lid)))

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

  i4 <- uniq_(ss_(x, x$level %==% 4L)$entry)
  lvl_4 <- ss_(x, x$entry %iin% i4)
  non_4 <- ss_(x, x$entry %!iin% i4)

  i3 <- uniq_(ss_(non_4, non_4$level %==% 3L)$entry)
  lvl_3 <- ss_(non_4, non_4$entry %iin% i3)
  non_3 <- ss_(non_4, non_4$entry %!iin% i3)

  i2 <- uniq_(ss_(non_3, non_3$level %==% 2L)$entry)
  lvl_2 <- ss_(non_3, non_3$entry %iin% i2)
  non_2 <- ss_(non_3, non_3$entry %!iin% i2)

  i1 <- uniq_(ss_(non_2, non_2$level %==% 1L)$entry)
  lvl_1 <- ss_(non_2, non_2$entry %iin% i1)
  lvl_1 <- ss_(lvl_1, lvl_1$field %!=% "Level", names(lvl_1) %!=% "level")

  list(
    `4` = ss_(lvl_4, lvl_4$field %!=% "Level"),
    `3` = ss_(lvl_3, lvl_3$field %!=% "Level"),
    `2` = ss_(lvl_2, lvl_2$field %!=% "Level"),
    `1` = lvl_1
  )
}
