#' Axes of Classification
#'
#' @details
#' Methods for `add_axis`:
#' `r doclisting::methods_list("add_axis")`
#'
#' @param x An S7 object that inherits from `<Axis>` object
#' @param code `<chr>` alphanumeric scalar; default is `NULL`
#' @param output `"reduce"` or `"accumulate"` (the default)
#' @returns Altered S7 object that inherits from `<Axis>` object
#' @examples
#' section("0") |>
#'   add_axis("1") |>
#'   add_axis("2") |>
#'   add_axis("Y") |>
#'   add_axis("X") |>
#'   add_axis("0") |>
#'   add_axis("Z")
#'
#' as_code("3C1", "reduce")
#'
#' as_code("3C1ZX8Z")
#'
#' @export
add_axis := S7::new_generic("x", function(x, code = NULL) {
  S7::S7_dispatch()
})

#' @rdname add_axis
#' @export
as_code <- function(x, output = "accumulate") {
  check_character(x, allow_na = FALSE)
  if (nchar(x) == 1L) {
    return(section(x))
  }
  x <- strsplit(x, "") |> .subset2(1L)
  switch(
    rlang::arg_match0(output, c("reduce", "accumulate")),
    accumulate = purrr::accumulate(x[-1L], add_axis, .init = section(x[1L])),
    reduce = purrr::reduce(x[-1L], add_axis, .init = section(x[1L]))
  )
}

#' @noRd
child_ <- function(x, col, idx) {
  ss_(
    x,
    row = if (length(idx) <= 1L) {
      x[[col]] %==% idx
    } else {
      x[[col]] %iin% idx
    }
  )
}

#' @rdname add_axis
#' @export
section <- function(code = NULL) {
  x <- Process_Sections()
  if (is.null(code)) {
    return(x)
  }

  code <- toupper(code)

  if (code %!in_% c(0:9, "B", "C", "D", "F", "G", "H", "X")) {
    CD <- cli::cli_vec(
      c("0-9", "B", "C", "D", "F", "G", "H", "X"),
      style = list("vec-last" = " or ")
    )
    cli::cli_abort("{.arg code} must be one of {.pkg {CD}}")
  }

  x <- ss_(x, x$code %==% code)

  Section(
    code = x$code,
    value = x$code,
    label = x$label,
    child = child_(
      Process_Systems(),
      "id",
      if (x$systems > 1L) seq.int(x$start, x$end) else x$start
    )
  )
}

#' @noRd
S7::method(add_axis, Section) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }

  z <- ss_(x@child, x@child$code %==% toupper(code))

  System(
    code = z$system,
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    child = child_(
      Process_Tables(),
      "id",
      if (z$tables > 1L) seq.int(z$start, z$end) else z$start
    )
  )
}

#' @noRd
S7::method(add_axis, System) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }

  z <- ss_(x@child, x@child$code %==% toupper(code))

  Table(
    code = z$table,
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    description = z$description,
    child = child_(Process_Rows(), "table", z$id)
  )
}

#' @noRd
S7::method(add_axis, Table) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }

  z <- ss_(
    x@child,
    isect_(
      x@child$pos %==% 4L,
      x@child$code %==% toupper(code)
    )
  )

  Row(
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    child = ss_(
      x@child,
      isect_(
        x@child$pos %!=% 4L,
        x@child$row %==% z$row
      )
    )
  )
}

#' @noRd
S7::method(add_axis, Row) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }

  z <- ss_(
    x@child,
    isect_(
      x@child$pos %==% 5L,
      x@child$code %==% toupper(code)
    )
  )

  Cell(
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    child = ss_(x@child, x@child$pos %!=% 5L)
  )
}

#' @noRd
S7::method(add_axis, Cell) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }
  z <- ss_(
    x@child,
    isect_(
      x@child$pos %==% 6L,
      x@child$code %==% toupper(code)
    )
  )

  Atom(
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    child = ss_(x@child, x@child$pos %!=% 6L)
  )
}

#' @noRd
S7::method(add_axis, Atom) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }
  code <- toupper(code)

  z <- ss_(
    x@child,
    isect_(
      x@child$pos %==% 7L,
      x@child$code %==% code
    )
  )

  Code(
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    description = ss_(
      order_file("codes")$description,
      order_file("codes")$code %==% p_(x@code, z$code)
    )
  )
}
