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
#' as_code("3C1")
#'
#' as_code("3C1ZX8Z", "accumulate")
#'
#' @export
add_axis := S7::new_generic("x", function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }
  code <- toupper(code)

  S7::S7_dispatch()
})

#' @rdname add_axis
#' @export
as_code <- function(x, output = "reduce") {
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
  if (is.null(code)) {
    return(x)
  }

  code <- toupper(code)

  if (code %!in_% procedural::SECTION$code) {
    CD <- cli::cli_vec(
      procedural::SECTION$code,
      style = list("vec-last" = " or ")
    )
    cli::cli_abort("{.arg code} must be one of {.pkg {CD}}")
  }

  x <- ss_(procedural::SECTION, procedural::SECTION$code %==% code)

  Section(
    code = x$code,
    value = x$code,
    label = x$label,
    child = ss_(procedural::SYSTEM, procedural::SYSTEM$section %==% code)
  )
}

#' @noRd
S7::method(add_axis, Section) <- function(x, code = NULL) {
  z <- ss_(x@child, x@child$code %==% code)

  System(
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    child = child_(
      Process_Tables(),
      "id",
      if (z$N > 1L) seq.int(z$start, z$end) else z$start
    )
  )
}

#' @noRd
S7::method(add_axis, System) <- function(x, code = NULL) {
  z <- ss_(x@child, x@child$code %==% code)

  Table(
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    description = z$description,
    child = child_(Process_Rows(), "table", z$id)
  )
}

#' @noRd
S7::method(add_axis, Table) <- function(x, code = NULL) {
  z <- ss_(
    x@child,
    isect_(
      x@child$pos %==% 4L,
      x@child$code %==% code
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
  z <- ss_(
    x@child,
    isect_(
      x@child$pos %==% 5L,
      x@child$code %==% code
    )
  )

  S7::convert(
    x,
    Cell,
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    child = ss_(x@child, x@child$pos %!=% 5L)
  )
}

#' @noRd
S7::method(add_axis, Cell) <- function(x, code = NULL) {
  z <- ss_(
    x@child,
    isect_(
      x@child$pos %==% 6L,
      x@child$code %==% code
    )
  )

  S7::convert(
    x,
    Atom,
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    child = ss_(x@child, x@child$pos %!=% 6L)
  )
}

#' @noRd
S7::method(add_axis, Atom) <- function(x, code = NULL) {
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
