#' @noRd
definitions_file <- function() {
  x <- load_parquet(
    "definitions",
    c("record_index", "entity", "field", "value", "value_kind")
  )

  x <- av_(
    x,
    section = fill_if_(
      x$entity == "section" & x$value_kind == "attribute",
      x$value
    ),
    axis = if_(
      x$entity == "axis" & x$value_kind == "attribute",
      x$value
    ),
    title = lead_if_(x$entity == "axis" & x$field == "title", x$value)
  )

  x <- ss_(
    x,
    x$entity %!=% "section",
    c("section", "axis", "title", "record_index", "entity", "field", "value")
  ) |>
    collapse::rsplit(~record_index) |>
    purrr::map(function(z) {
      gv_(z, "axis") <- fill_(gv_(z, "axis"))
      gv_(z, "title") <- fill_(gv_(z, "title"))
      gv_(z, "field") <- if_(
        z$entity == "axis/terms/includes",
        "includes",
        z$field
      )
      ss_(z, z$entity %!=% "axis")
    }) |>
    rbind_()

  x <- av_(x, entry = csum_(x$field == "value"))
  collapse::settfmv(x, "axis", as.integer)
  collapse::setrename(x, axis = "pos")

  term <- ss_(x, x$field %==% "value", names(x) %!=% "field")
  collapse::setrename(term, value = "label")

  x <- join_(
    ss_(x, x$field %!=% "value"),
    term,
    on = c("entry", "section", "pos", "title"),
    multiple = TRUE
  )

  gv_(x, "field") <- cap_(x$field)

  x <- gv_(
    x,
    c("entry", "section", "pos", "title", "label", "field", "value")
  ) |>
    collapse::rsplit(~pos, keep.by = TRUE) |>
    name_(c("three", "four", "five", "six"))

  TAB <- Process_Tables()
  ROW <- Process_Rows() |> gv_(c("table", "pos", "title", "code", "label"))

  # Operation ==> 3
  x$three <- join_(
    x$three,
    av_(TAB, section = substr(TAB$table, 1L, 1L)) |>
      gv_(c("section", "pos", "title", "code", "label"))
  )

  # Body Part ==> 4
  x$four <- join_(
    x$four,
    join_(
      ss_(ROW, ROW$pos %==% 4L) |> uniq_(),
      av_(TAB, section = substr(TAB$table, 1L, 1L)) |> gv_(c("id", "section")),
      on = c("table" = "id")
    ) |>
      gv_(c("section", "pos", "title", "code", "label")) |>
      uniq_()
  )

  # Approach ==> 5
  x$five <- join_(
    x$five,
    join_(
      ss_(ROW, ROW$pos %==% 5L), # |> uniq_(),
      av_(TAB, section = substr(TAB$table, 1L, 1L)) |> gv_(c("id", "section")),
      multiple = TRUE,
      on = c("table" = "id")
    ) |>
      gv_(c("section", "pos", "title", "code", "label")) # |> uniq_()
  ) |>
    print(n = Inf)

  # Bind 3/4/5, Leave 6 for Device Aggregation
  x$DONE <- collapse::get_elem(
    x,
    "three|four|five",
    regex = TRUE
  ) |>
    rbind_() |>
    corder_(c(
      "entry",
      "section",
      "pos",
      "code",
      "title",
      "label",
      "field",
      "value"
    )) |>
    rorder_(c("entry", "pos", "code"))

  collapse::get_elem(x, "three|four|five", regex = TRUE, invert = TRUE)
}

#' @noRd
process_includes <- function() {
  x <- definitions_file()$DONE
  collapse::setrename(x, value = "includes")
  ss_(x, x$field %==% "Includes", names(x) %!iin% c("field", "entry"))
}

#' @noRd
process_explanation <- function() {
  x <- definitions_file()$DONE
  collapse::setrename(x, value = "explanation")
  ss_(x, x$field %==% "Explanation", names(x) %!iin% c("field", "entry"))
}

#' @noRd
process_definitions <- function() {
  x <- definitions_file()$DONE
  collapse::setrename(x, value = "definition")
  ss_(x, x$field %==% "Definition", names(x) %!iin% c("field", "entry"))
}
