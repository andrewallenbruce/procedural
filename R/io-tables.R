#' @noRd
process_head <- function(x) {
  x <- ss_(x, x$head, c("table", "FIELD", "VALUE"))
  x <- av_(x, axis = fill_(if_(x$FIELD == "pos", x$VALUE, NA)))
  x <- ss_(x, x$FIELD %!=% "pos")
  x <- av_(x, title = fill_(if_(x$FIELD == "title", x$VALUE, NA)))
  x <- ss_(x, x$FIELD %!=% "title")
  x <- av_(x, code = fill_(if_(x$FIELD == "code", x$VALUE, NA)))
  x <- ss_(x, x$FIELD %!=% "code", c("table", "axis", "title", "code", "VALUE"))
  collapse::setrename(x, VALUE = "label")
  collapse::settfmv(x, "axis", as.integer)
  return(x)
}

#' @noRd
process_tail <- function(x) {
  x <- ss_(x, !x$head, names(x) %!iin% c("head", "ENTITY"))
  x <- ss_(x, x$FIELD %!iin% c("codes", "values"), names(x) %!=% "SOURCE")
  x <- av_(x, axis = fill_(if_(x$FIELD == "pos", x$VALUE, NA)))
  x <- ss_(x, x$FIELD %!=% "pos")
  x <- av_(x, title = fill_(if_(x$FIELD == "title", x$VALUE, NA)))
  x <- ss_(x, x$FIELD %!=% "title")
  x <- av_(x, code = if_(x$FIELD == "code", x$VALUE, NA))
  x <- av_(x, value = lead_(if_(x$FIELD == "value", x$VALUE, NA)))
  x <- ss_(
    x,
    whichnotNA_(x$code),
    c("table", "row", "cell", "axis", "title", "code", "value")
  )
  collapse::settfmv(x, "axis", as.integer)
  return(x)
}

#' @noRd
process_extra <- function(x, tails) {
  x <- ss_(x, !x$head, names(x) %!iin% c("head", "ENTITY"))

  ## No. of Codes in each Row
  CODES <- ss_(x, x$FIELD %==% "codes", c("table", "row", "VALUE"))
  collapse::setrename(CODES, VALUE = "codes")
  collapse::settfmv(CODES, "codes", as.integer)

  ## No. of Values in each Cell
  VALUES <- ss_(x, x$FIELD %==% "values", c("table", "row", "cell", "VALUE"))
  collapse::setrename(VALUES, VALUE = "codes")
  collapse::settfmv(VALUES, "codes", as.integer)

  SUMMARY <- collapse::qTBL(cheapr::col_c(
    collapse::fcountv(
      ss_(tails, tails$axis %==% 4L),
      cols = "table",
      name = "rows"
    ),
    codes = unname(collapse::fsum(CODES$codes, CODES$table))
  ))

  list(
    codes = CODES,
    values = VALUES,
    summary = SUMMARY
  )
}

#' @noRd
process_section <- function(x, o) {
  collapse::qTBL(cheapr::col_c(
    uniq_(ss_(x, x$axis %==% 1L, c("axis", "title", "code", "label"))),
    ss_(o$section, col = c("id", "start", "end", "systems"))
  )) |>
    corder_(c("id", "axis", "title", "code", "label"))
}

#' @noRd
process_system <- function(x, o) {
  x <- ss_(x, x$axis %iin% 1:2, c("axis", "title", "code", "label"))
  x <- av_(
    x,
    system = p_(fill_(if_(x$axis == 1L, x$code, NA_character_)), x$code)
  )
  x <- ss_(x, x$axis %!=% 1L) |> uniq_()
  x <- join_(av_(x, id = irow_(x)), o$system, on = c("id", "system"))
  corder_(x, c("id", "axis", "title", "system"))
}

#' @noRd
process_tables <- function(extra = FALSE) {
  x <- load_parquet("tables")

  x <- ss_(
    x,
    x$field %!=% "definition",
    c("field", "value", "entity", "source")
  )

  gv_(x, "field") <- cheapr::val_replace(
    gv_(x, "field"),
    "label/code",
    "code"
  )

  collapse::setrename(x, toupper)

  x <- ss_(x, which_not_(x$ENTITY == "axis" & x$FIELD == "values"))

  x <- av_(
    x,
    id = irow_(x),
    table = csum_(x$FIELD == "pos" & x$VALUE == "1" & x$ENTITY == "axis"),
    head = x$ENTITY == "axis"
  )

  x <- collapse::gby(x, table) |>
    collapse::mtt(row = csum_(SOURCE == "pcsRow/@codes")) |>
    collapse::gby(row) |>
    collapse::mtt(
      cell = lead_(csum_(SOURCE == "pcsRow/axis/@values"))
    ) |>
    collapse::fungroup() |>
    corder_(c("head", "id", "table", "row", "cell"))

  o <- process_order()
  h <- process_head(x)
  r <- process_tail(x)

  result <- list(
    Sections = process_section(h, o),
    Systems = process_system(h, o),
    Tables = finalize_Tables(h, o, r),
    Rows = r
  )

  if (!extra) {
    return(result)
  }

  cheapr::list_combine(
    result,
    process_extra(x, result$Rows)
  )
}

#' @noRd
finalize_Tables <- function(x, o, r) {
  collapse::setrename(x, id = "table")
  x <- join_(x, ss_(o$table, col = c("id", "table")), on = "id")
  x <- ss_(
    x,
    x$axis %==% 3L,
    c("id", "axis", "title", "table", "code", "label")
  )
  x <- av_(x, rows = count_(ss_(r, r$axis %==% 4L, c("table"))$table)$count)
  x <- av_(x, start = csum_(c_(1L, x$rows))[irow_(x)])
  x <- av_(x, end = lead_(x$start) - 1L)
  i <- nrow_(x)
  x$end[i] <- x$start[i] + x$rows[i] - 1L
  gv_(
    x,
    c("id", "axis", "title", "table", "code", "label", "start", "end", "rows")
  )
}
