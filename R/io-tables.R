#' @noRd
Tables_File <- function(profile = NULL) {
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

  if (is.null(profile)) {
    return(x)
  }
  switch(
    rlang::arg_match(profile, values = c("tables", "rows")),
    tables = x$Tables,
    rows = x$Rows
  )
}

#' @noRd
Group_Rows <- function(x) {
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
Tables_Summary <- function() {
  x <- Group_Rows(Tables_File("rows"))
  x <- ss_(x, x$field %iin% c("codes", "values"), names(x) %!=% "field")
  collapse::setrename(x, value = "N")
  collapse::settfmv(x, "N", as.integer)
  list(
    Codes = ss_(x, x$cell %==% 0L, names(x) %!=% "cell"),
    Values = ss_(x, x$cell %!=% 0L)
  )
}

#' @noRd
Process_Rows <- function() {
  x <- Group_Rows(Tables_File("rows"))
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
Format_Tables <- function() {
  x <- Tables_File("tables")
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

#' @noRd
Process_Sections <- function() {
  x <- Format_Tables()
  collapse::qTBL(cheapr::col_c(
    uniq_(ss_(x, x$pos %==% 1L, c("pos", "title", "code", "label"))),
    ss_(process_order("sections"), col = c("id", "start", "end", "systems"))
  )) |>
    corder_(c("id", "pos", "title", "code", "label"))
}

#' @noRd
Process_Systems <- function() {
  x <- Format_Tables()
  x <- ss_(x, x$pos %iin% 1:2, c("pos", "title", "code", "label"))
  x <- av_(x, system = p_(fill_if_(x$pos == 1L, x$code), x$code))
  x <- uniq_(ss_(x, x$pos %!=% 1L))
  x <- join_(
    av_(x, id = irow_(x)),
    process_order("systems"),
    on = c("id", "system")
  )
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
  gv_(x, N)
}

#' @noRd
Process_Tables <- function() {
  x <- Format_Tables()
  collapse::setrename(x, table = "id")
  x <- join_(x, gv_(process_order("tables"), c("id", "table")), on = "id")

  N <- c("id", "pos", "title", "table", "code", "label")
  x <- ss_(x, x$pos %==% 3L, N)

  ROWS <- Process_Rows()

  x <- av_(
    x,
    rows = count_(ss_(ROWS, ROWS$pos %==% 4L, c("table"))$table)$count
  )
  x <- av_(x, start = csum_(c_(1L, x$rows))[irow_(x)])
  x <- av_(x, end = lead_(x$start) - 1L)

  i <- nrow_(x)
  x$end[i] <- x$start[i] + x$rows[i] - 1L

  join_(
    gv_(x, c(N, "start", "end", "rows")),
    order_file("table"),
    on = c("id", "table")
  )
}
