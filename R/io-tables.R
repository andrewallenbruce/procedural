#' @noRd
tables_file <- function() {
  x <- gv_(load_parquet("tables"), c("field", "value", "entity", "source"))
  gv_(x, "field") <- replace_(gv_(x, "field"), "label/code", "code")
  x <- ss_(x, x$field %!=% "definition")
  x <- ss_(x, -isect_(x$entity %==% "axis", x$field %==% "values"))
  x <- av_(
    x,
    id = irow_(x),
    table = csum_(x$field == "pos" & x$value == "1" & x$entity == "axis"),
    HEAD = x$entity == "axis"
  ) |>
    collapse::rsplit(~HEAD) |>
    name_(c("Rows", "Tables"))

  x$Tables <- process_tables(x$Tables)
  x$Sums <- list_sums_(x$Rows)
  x$Rows <- process_rows(x$Rows)
  o <- process_order()
  rlang::list2(
    Sections = process_section(h = x$Tables, o = o$Sections),
    Systems = process_system(h = x$Tables, o = o$Systems),
    Tables = finalize_Tables(h = x$Tables, o = o$Tables, r = x$Rows),
    Rows = x$Rows,
    !!!x$Sums
  )
}

#' @noRd
process_tables <- function(x) {
  x <- av_(x, AXIS = fill_(if_(x$field == "pos", x$value, NA)))
  x <- ss_(x, x$field %!=% "pos", names(x) %!=% "source")
  x <- av_(x, title = fill_(if_(x$field == "title", x$value, NA)))
  x <- ss_(x, x$field %!=% "title")
  x <- av_(x, code = fill_(if_(x$field == "code", x$value, NA)))
  x <- ss_(x, x$field %!=% "code")
  collapse::setrename(x, value = "label", AXIS = "pos")
  collapse::settfmv(x, "pos", as.integer)
  gv_(x, c("table", "pos", "title", "code", "label"))
}

#' @noRd
group_rows_ <- function(x) {
  collapse::group_by_vars(x, "table") |>
    collapse::mtt(
      row = csum_(entity == "pcsRow" & source == "pcsRow/@codes")
    ) |>
    collapse::group_by_vars("row") |>
    collapse::mtt(
      cell = lead_(csum_(source == "pcsRow/axis/@values"))
    ) |>
    collapse::fungroup() |>
    gv_(c("id", "table", "row", "cell", "field", "value"))
}

#' @noRd
list_sums_ <- function(x) {
  x <- group_rows_(x)
  x <- ss_(x, x$field %iin% c("codes", "values"), names(x) %!=% "field")
  collapse::setrename(x, value = "N")
  collapse::settfmv(x, "N", as.integer)
  list(
    Codes = ss_(x, x$cell %==% 0L, names(x) %!=% "cell"),
    Values = ss_(x, x$cell %!=% 0L)
  )
}

#' @noRd
process_rows <- function(x) {
  x <- group_rows_(x)
  x <- ss_(x, x$field %!iin% c("codes", "values"))
  x <- av_(x, AXIS = fill_(if_(x$field == "pos", x$value, NA)))
  x <- ss_(x, x$field %!=% "pos")
  x <- av_(x, title = fill_(if_(x$field == "title", x$value, NA)))
  x <- ss_(x, x$field %!=% "title")
  x <- av_(x, code = if_(x$field == "code", x$value, NA))
  x <- av_(x, label = lead_(if_(x$field == "value", x$value, NA)))
  x <- ss_(x, whichnotNA_(x$code))
  collapse::setrename(x, AXIS = "pos")
  collapse::settfmv(x, "pos", as.integer)
  gv_(x, c("table", "row", "cell", "pos", "title", "code", "label"))
}

#' @noRd
process_section <- function(h, o) {
  collapse::qTBL(cheapr::col_c(
    uniq_(ss_(h, h$pos %==% 1L, c("pos", "title", "code", "label"))),
    ss_(o, col = c("id", "start", "end", "systems"))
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
  x <- join_(av_(x, id = irow_(x)), o, on = c("id", "system"))
  gv_(
    x,
    c("id", "pos", "title", "system", "code", "label", "start", "end", "tables")
  )
}

#' @noRd
finalize_Tables <- function(h, o, r) {
  collapse::setrename(h, table = "id")
  h <- join_(h, ss_(o, col = c("id", "table")), on = "id")
  h <- ss_(
    h,
    h$pos %==% 3L,
    c("id", "pos", "title", "table", "code", "label")
  )
  h <- av_(h, rows = count_(ss_(r, r$pos %==% 4L, c("table"))$table)$count)
  h <- av_(h, start = csum_(c_(1L, h$rows))[irow_(h)])
  h <- av_(h, end = lead_(h$start) - 1L)
  i <- nrow_(h)
  h$end[i] <- h$start[i] + h$rows[i] - 1L
  gv_(
    h,
    c("id", "pos", "title", "table", "code", "label", "start", "end", "rows")
  )
}
