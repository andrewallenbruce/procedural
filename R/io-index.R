#' @noRd
process_index <- function() {
  x <- index_init()
  list(
    none = index_no_levels(x),
    level = index_with_levels(x)
  )
}

#' @noRd
index_init <- function() {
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
    cheapr::intersect_(
      x$entity %!=% "letter",
      x$source %!=% "mainTerm/title",
      dups = FALSE
    ),
    cols_(x, "entity", TRUE)
  )

  av_(x, row = collapse::seq_row(x)) |>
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
      "term",
      "source"
    ))
}

#' @noRd
index_no_levels <- function(x) {
  x <- ss_(
    x,
    cheapr::intersect_(
      which_na_(x$level),
      which_na_(x$lid),
      dups = FALSE
    ),
    cols_(x, c("level", "lid", "source"), TRUE)
  )

  i <- count_(x$entry)
  i <- funique_(ss_(i, i$count > 1L)$key)

  single <- ss_(x, x$entry %!iin% i)
  multi <- ss_(x, x$entry %iin% i)

  slice_ <- \(x, what = c("use", "see"), out = FALSE) {
    x <- ss_(x, if (out) x$field %!iin% what else x$field %iin% what)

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

  x <- rbind_(
    slice_(single),
    slice_(single, TRUE),
    slice_(multi),
    slice_(multi, TRUE)
  )

  collapse::setrename(x, field = "tag")
  rorderv_(x, c("row", "letter", "entry"))
}

#' @noRd
index_with_levels <- function(x) {
  x <- ss_(
    x,
    cheapr::intersect_(
      which_na_(x$level, TRUE),
      which_na_(x$lid, TRUE),
      dups = FALSE
    ),
    cols_(x, "source", TRUE)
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

  i4 <- funique_(ss_(x, x$level %==% 4L)$entry)
  lvl_4 <- ss_(x, x$entry %iin% i4)
  non_4 <- ss_(x, x$entry %!iin% i4)

  i3 <- funique_(ss_(non_4, non_4$level %==% 3L)$entry)
  lvl_3 <- ss_(non_4, non_4$entry %iin% i3)
  non_3 <- ss_(non_4, non_4$entry %!iin% i3)

  i2 <- funique_(ss_(non_3, non_3$level %==% 2L)$entry)
  lvl_2 <- ss_(non_3, non_3$entry %iin% i2)
  non_2 <- ss_(non_3, non_3$entry %!iin% i2)

  i1 <- funique_(ss_(non_2, non_2$level %==% 1L)$entry)
  lvl_1 <- ss_(non_2, non_2$entry %iin% i1)
  lvl_1 <- ss_(lvl_1, lvl_1$field %!=% "Level", cols_(lvl_1, "level", TRUE))

  list(
    `4` = ss_(lvl_4, lvl_4$field %!=% "Level"),
    `3` = ss_(lvl_3, lvl_3$field %!=% "Level"),
    `2` = ss_(lvl_2, lvl_2$field %!=% "Level"),
    `1` = lvl_1
  )
}
