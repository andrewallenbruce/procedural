#' @noRd
process_tables <- function(x) {
  x <- ss_(x, x$HEAD, names(x) %!iin% c("HEAD", "source"))
  x <- av_(x, axis = fill_(if_(x$field == "pos", x$value, NA)))
  x <- ss_(x, x$field %!=% "pos")
  x <- av_(x, title = fill_(if_(x$field == "title", x$value, NA)))
  x <- ss_(x, x$field %!=% "title")
  x <- av_(x, code = fill_(if_(x$field == "code", x$value, NA)))
  x <- ss_(x, x$field %!=% "code")
  collapse::setrename(x, value = "label", axis = "pos")
  collapse::settfmv(x, "pos", as.integer)
  gv_(x, c("table", "pos", "title", "code", "label"))
}

#' @noRd
process_rows <- function(x) {
  x <- ss_(x, !x$HEAD, names(x) %!=% "HEAD") |>
    collapse::group_by_vars("table") |>
    collapse::mtt(row = csum_(source == "pcsRow/@codes")) |>
    collapse::group_by_vars("row") |>
    collapse::mtt(
      cell = lead_(csum_(source == "pcsRow/axis/@values"))
    ) |>
    collapse::fungroup() |>
    gv_(c("id", "table", "row", "cell", "field", "value"))

  x <- ss_(x, x$field %!iin% c("codes", "values"))
  x <- av_(x, axis = fill_(if_(x$field == "pos", x$value, NA)))
  x <- ss_(x, x$field %!=% "pos")
  x <- av_(x, title = fill_(if_(x$field == "title", x$value, NA)))
  x <- ss_(x, x$field %!=% "title")
  x <- av_(x, code = if_(x$field == "code", x$value, NA))
  x <- av_(x, label = lead_(if_(x$field == "value", x$value, NA)))
  x <- ss_(x, whichnotNA_(x$code))
  collapse::setrename(x, axis = "pos")
  collapse::settfmv(x, "pos", as.integer)
  gv_(x, c("table", "row", "cell", "pos", "title", "code", "label"))
}

#' @noRd
tables_file <- function() {
  x <- gv_(load_parquet("tables"), c("field", "value", "entity", "source"))
  x <- ss_(x, x$field %!=% "definition")
  gv_(x, "field") <- replace_(gv_(x, "field"), "label/code", "code")
  x <- ss_(x, which_not_(x$entity == "axis" & x$field == "values"))
  x <- av_(
    x,
    id = irow_(x),
    table = csum_(x$field == "pos" & x$value == "1" & x$entity == "axis"),
    HEAD = x$entity == "axis"
  )

  h <- process_tables(x)
  r <- process_rows(x)
  o <- process_order()

  list(
    Sections = process_section(h, o),
    Systems = process_system(h, o),
    Tables = finalize_Tables(h, o, r),
    Rows = r
  )
}

#' @noRd
process_section <- function(h, o) {
  collapse::qTBL(cheapr::col_c(
    uniq_(ss_(h, h$pos %==% 1L, c("pos", "title", "code", "label"))),
    ss_(o$Sections, col = c("id", "start", "end", "systems"))
  )) |>
    corder_(c("id", "pos", "title", "code", "label"))
}

#' @noRd
process_system <- function(h, o) {
  x <- ss_(h, h$pos %iin% 1:2, c("pos", "title", "code", "label"))
  x <- av_(
    x,
    system = p_(fill_(if_(x$pos == 1L, x$code, NA_character_)), x$code)
  )
  x <- uniq_(ss_(x, x$pos %!=% 1L))
  x <- join_(av_(x, id = irow_(x)), o$Systems, on = c("id", "system"))
  gv_(x, c("id", "pos", "title", "system", "code", "label", "start", "end", "tables"))
}

#' @noRd
finalize_Tables <- function(x, o, r) {
  collapse::setrename(x, id = "table")
  x <- join_(x, ss_(o$Tables, col = c("id", "table")), on = "id")
  x <- ss_(
    x,
    x$pos %==% 3L,
    c("id", "pos", "title", "table", "code", "label")
  )
  x <- av_(x, rows = count_(ss_(r, r$pos %==% 4L, c("table"))$table)$count)
  x <- av_(x, start = csum_(c_(1L, x$rows))[irow_(x)])
  x <- av_(x, end = lead_(x$start) - 1L)
  i <- nrow_(x)
  x$end[i] <- x$start[i] + x$rows[i] - 1L
  gv_(
    x,
    c("id", "pos", "title", "table", "code", "label", "start", "end", "rows")
  )
}
