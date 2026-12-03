#' @noRd
definitions_file <- function() {
  x <- load_parquet("definitions")

  # create section/axis/name columns ----------------------------------------
  x <- av_(
    x,
    section = fill_(
      if_(
        x$entity == "section" & x$value_kind == "attribute",
        x$value,
        NA_character_
      )
    ),
    axis = if_(
      x$entity == "axis" & x$value_kind == "attribute",
      x$value,
      NA_character_
    ),
    name = cheapr::lag_(
      if_(
        x$entity == "axis" & x$field == "title",
        x$value,
        NA_character_
      ),
      -1L
    )
  )

  x <- ss_(
    x,
    x$entity %!=% "section",
    colmatch(
      x,
      c(
        "section",
        "axis",
        "name",
        "record_index",
        "entity",
        "field",
        "value"
      )
    )
  )
  x <- collapse::rsplit(x, ~record_index)
  x <- purrr::map(x, map_definitions_file)
  x <- rbind_(x)

  x <- av_(x, entry = csum_(x$field == "value"))
  collapse::settfmv(x, "axis", as.integer)

  term <- ss_(x, x$field %==% "value", colnames(x) %!=% "field")
  collapse::setrename(term, value = "term")

  x <- join_(
    ss_(x, x$field %!=% "value"),
    term,
    on = c("entry", "section", "axis", "name"),
    multiple = TRUE
  )

  gv_(x, "field") <- cap_(x$field)
  gv_(x, c("entry", "section", "axis", "name", "term", "field", "value"))
}

#' @noRd
map_definitions_file <- function(x) {
  gv_(x, "axis") <- fill_(x$axis)
  gv_(x, "name") <- fill_(x$name)
  gv_(x, "field") <- if_(x$entity == "axis/terms/includes", "includes", x$field)

  x <- ss_(x, x$entity %!=% "axis")
  x <- av_(x, entry = x$entity == "axis/terms/title")
  x <- av_(x, run = vctrs::vec_identify_runs(x$entry))

  runs <- count_(pull_(ss_(x, x$entry), "run"))
  runs <- pull_(ss_(runs, runs$count > 1L), "key")

  xrun <- ss_(x, x$run %iin% runs)
  x <- ss_(x, x$run %!iin% runs)

  if (nrow_(xrun) > 0L) {
    x <- rbind_(
      x,
      collapse::gby(xrun, run) |>
        collapse::mtt(value = p0_(value, collapse = " | ")) |>
        funique_(cols = "run") |>
        collapse::fungroup()
    ) |>
      rorderv_("run")
  }

  gv_(x, c("run", "entry", "entity")) <- NULL
  return(x)
}

#' @noRd
process_includes <- function() {
  x <- definitions_file()
  x <- ss_(x, x$field %==% "Includes", colnames(x) %!=% "field")
  collapse::setrename(x, value = "includes")

  i <- count_(x$entry)
  i <- pull_(ss_(i, i$count > 1L), "key")

  rbind_(
    ss_(x, x$entry %!iin% i),
    ss_(x, x$entry %iin% i) |>
      collapse::gby(entry, term) |>
      collapse::mtt(includes = p0_(includes, collapse = " | ")) |>
      collapse::fungroup() |>
      funique_()
  ) |>
    rorderv_("entry")
}

#' @noRd
process_explanation <- function() {
  x <- definitions_file()
  x <- ss_(x, x$field %==% "Explanation", colnames(x) %!=% "field")
  collapse::setrename(x, value = "explanation")
  return(x)
}

#' @noRd
process_definitions <- function() {
  x <- definitions_file()
  x <- ss_(x, x$field %==% "Definition", colnames(x) %!=% "field")
  collapse::setrename(x, value = "definition")
  return(x)
}
