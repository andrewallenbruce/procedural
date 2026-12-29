#' Axes of Classification
#'
#' @details
#' Methods for `add_axis`:
#' `r doclisting::methods_list("add_axis")`
#'
#' @param x An S7 object that inherits from `<Axis>` object
#' @param code `<chr>` alphanumeric scalar; default is `NULL`
#' @param ... dots
#' @returns An altered S7 object that inherits from `<Axis>` object
#' @examples
#' section()
#'
#' section("0") |>
#'   add_axis("1") |>
#'   add_axis("2") |>
#'   add_axis("Y") |>
#'   add_axis("X") |>
#'   add_axis("0") |>
#'   add_axis("Z")
#'
#' section("3") |>
#'   add_axis("C") |>
#'   add_axis("1") |>
#'   add_axis("Z") |>
#'   add_axis("X") |>
#'   add_axis("8") |>
#'   add_axis("Z")
#'
#' as_code("3C1ZX8Z")
#'
#' @export
add_axis := S7::new_generic("x")

#' Accumulate Code
#'
#' @param x Complete PCS code
#' @param output `"reduce"` or `"accumulate"` (the default)
#' @returns list of `<Axis>` objects
#' @keywords internal
#' @export
as_code <- function(x = "3C1ZX8Z", output = "accumulate") {
  .sect <- substr(x, 1L, 1L) |> section()
  .code <- substr(x, 2L, 7L) |> strsplit("") |> .subset2(1L)
  switch(
    rlang::arg_match(output, c("reduce", "accumulate")),
    accumulate = purrr::accumulate(.code, add_axis, .init = .sect),
    reduce = purrr::reduce(.code, add_axis, .init = .sect)
  )
}

#' @rdname add_axis
#' @export
section <- function(code = NULL) {
  if (is.null(code)) {
    return(Process_Sections())
  }

  x <- Process_Sections()
  x <- ss_(x, x$code %==% code)
  i <- x$start:x$end
  y <- Process_Systems()

  Section(
    code = x$code,
    value = x$code,
    label = x$label,
    child = ss_(
      y,
      row = if (length(i) <= 1L) {
        y$id %==% i
      } else {
        y$id %iin% i
      }
    )
  )
}

#' @noRd
S7::method(add_axis, Section) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }
  z <- ss_(x@child, x@child$code %==% code)
  i <- z$start:z$end
  y <- Process_Tables()

  System(
    code = z$system,
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    child = ss_(
      y,
      row = if (length(i) <= 1L) {
        y$id %==% i
      } else {
        y$id %iin% i
      }
    )
  )
}

#' @noRd
S7::method(add_axis, System) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }
  z <- ss_(x@child, x@child$code %==% code)
  y <- Process_Rows()

  Table(
    code = z$table,
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    description = z$description,
    child = ss_(
      y,
      row = if (length(z$id) <= 1L) {
        y$table %==% z$id
      } else {
        y$table %iin% z$id
      }
    )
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
  if (is.null(code)) {
    return(x)
  }
  z <- ss_(
    x@child,
    isect_(
      x@child$pos %==% 5L,
      x@child$code %==% code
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
      x@child$code %==% code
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
