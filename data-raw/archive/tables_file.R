#' @noRd
map_definitions_file <- function(x) {
  gv_(x, "axis") <- fill_(gv_(x, "axis"))
  gv_(x, "title") <- fill_(gv_(x, "title"))
  gv_(x, "field") <- if_(x$entity == "axis/terms/includes", "includes", x$field)
  ss_(x, x$entity %!=% "axis")

  x <- av_(x, entry = x$entity == "axis/terms/title")
  x <- av_(x, run = runs_(x$entry))

  runs <- count_(pull_(ss_(x, x$entry), "run"))
  runs <- pull_(ss_(runs, runs$count > 1L), "key")

  xrun <- ss_(x, x$run %iin% runs)
  x <- ss_(x, x$run %!iin% runs)

  if (nrow_(xrun) > 0L) {
    x <- rbind_(
      x,
      collapse::group_by_vars(xrun, "run") |>
        collapse::mtt(value = p_(value, collapse = " | ")) |>
        uniq_(cols = "run") |>
        collapse::fungroup()
    ) |>
      rorder_("run")
  }

  gv_(x, c("run", "entry", "entity")) <- NULL
  return(x)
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
  x <- av_(x, AXIS = fill_if_(x$field == "pos", x$value))
  x <- ss_(x, x$field %!=% "pos")
  x <- av_(x, title = fill_if_(x$field == "title", x$value))
  x <- ss_(x, x$field %!=% "title")
  x <- av_(x, code = if_(x$field == "code", x$value, NA))
  x <- av_(x, label = lead_if_(x$field == "value", x$value))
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
  h <- ss_(h, h$pos %iin% 1:2, c("pos", "title", "code", "label"))
  h <- av_(h, system = p_(fill_if_(h$pos == 1L, h$code), h$code))
  h <- uniq_(ss_(h, h$pos %!=% 1L))
  h <- join_(av_(h, id = irow_(h)), o, on = c("id", "system"))
  N <- c(
    "id",
    "pos",
    "title",
    "system",
    "code",
    "label",
    "start",
    "end",
    "tables"
  )
  gv_(h, N)
}

#' @noRd
finalize_Tables <- function(h, o, r) {
  N <- c("id", "pos", "title", "table", "code", "label")
  collapse::setrename(h, table = "id")
  h <- join_(h, ss_(o, col = c("id", "table")), on = "id")
  h <- ss_(h, h$pos %==% 3L, N)
  h <- av_(h, rows = count_(ss_(r, r$pos %==% 4L, c("table"))$table)$count)
  h <- av_(h, start = csum_(c_(1L, h$rows))[irow_(h)])
  h <- av_(h, end = lead_(h$start) - 1L)
  i <- nrow_(h)
  h$end[i] <- h$start[i] + h$rows[i] - 1L
  N <- c("id", "pos", "title", "table", "code", "label", "start", "end", "rows")
  gv_(h, N)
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
  x <- av_(x, AXIS = fill_if_(x$field == "pos", x$value))
  x <- ss_(x, x$field %!=% "pos", names(x) %!=% "source")
  x <- av_(x, title = fill_if_(x$field == "title", x$value))
  x <- ss_(x, x$field %!=% "title")
  x <- av_(x, code = fill_if_(x$field == "code", x$value))
  x <- ss_(x, x$field %!=% "code")
  collapse::setrename(x, value = "label", AXIS = "pos")
  collapse::settfmv(x, "pos", as.integer)
  gv_(x, c("table", "pos", "title", "code", "label"))
}
