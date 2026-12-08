#' @noRd
process_tables <- function(add_order = FALSE) {
  x <- load_parquet("tables")
  collapse::setrename(x, table = "record_index")
  x <- ss_(
    x,
    x$field %!iin% c("definition", "values"),
    colmatch(x, c("table", "entity", "field", "value"))
  )

  gv_(x, "field") <- cheapr::val_replace(x$field, "label/code", "code")

  x <- collapse::rsplit(x, ~table, keep.by = TRUE)
  x <- purrr::map(x, map_tables)
  x <- rbind_(x)
  collapse::setrename(x, axis = "pos")
  collapse::settfmv(x, "axis", as.integer)

  if (add_order) {
    x <- add_tables_order(x)
  }
  return(x)
}

#' @noRd
map_tables <- function(x) {
  tab <- ss_(
    x,
    x$entity %==% "axis",
    cols_(x, c("table", "entity"), TRUE)
  ) |>
    collapse::rsplit(~field) |>
    collapse::qTBL() |>
    collapse::colorderv(c("pos", "title", "code", "label"))

  grab <- \(x, n) pull_(ss_(x, x[["field"]] %==% n), "value")

  row <- av_(
    ss_(
      x,
      x$entity %!iin% c("axis", "pcsRow"),
      cols_(x, c("table", "entity"), TRUE)
    ),
    row = csum_(x$field == "pos")
  )

  row$field <- cheapr::val_replace(row$field, "value", "label")

  row <- collapse::rsplit(row, ~row) |>
    purrr::map(function(x) {
      cheapr::col_c(
        .args = list(
          cheapr::fast_df(
            .args = list(
              pos = grab(x, "pos"),
              title = grab(x, "title")
            )
          ),
          cheapr::fast_df(
            .args = list(
              code = grab(x, "code"),
              label = grab(x, "label")
            )
          )
        )
      )
    })

  row <- rbind_(tab, rbind_(row))
  av_(row, table = rep.int(x$table[1L], nrow_(row)))
}

#' @noRd
add_tables_order <- function(x) {
  o <- process_order()
  o <- ss_(o, o$valid %==% 0L, cols_(o, "order", TRUE))
  collapse::setrename(o, axis = "valid", label = "description")
  rbind_(x, av_(o, title = rep.int("Table", nrow_(o)))) |>
    rorder_(c("table", "axis"))
}
