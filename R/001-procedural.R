#' @noRd
class_axis := S7::new_class(
  abstract = TRUE,
  properties = list(
    code = S7::class_character,
    pos = S7::class_integer,
    title = S7::class_character,
    value = S7::class_any,
    label = S7::class_any,
    child = S7::class_any
  )
)

#' @noRd
Section := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = S7::new_property(getter = function(self) 1L),
    title = S7::new_property(getter = function(self) "Section")
  )
)

#' @noRd
System := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = S7::new_property(getter = function(self) 1:2)
  )
)

#' @noRd
Table := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = S7::new_property(getter = function(self) 1:3),
    description = S7::class_character
  )
)

#' @noRd
Row := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = S7::new_property(getter = function(self) 1:4)
  )
)

#' @noRd
Cell := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = S7::new_property(getter = function(self) 1:5)
  )
)

#' @noRd
Atom := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = S7::new_property(getter = function(self) 1:6)
  )
)

#' @noRd
Code := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = S7::new_property(getter = function(self) 1:7),
    description = S7::class_character
  )
)

#' Add Axis Value
#'
#' @details
#' Methods for `add_axis`:
#' `r doclisting::methods_list("add_axis")`
#'
#' @param x An S7 object that inherits from `<class_axis>`
#' @param ... dots
#' @returns An altered S7 object that inherits from `<class_axis>`
#' @examples
#' section("3") |>
#'   add_axis("C") |>
#'   add_axis("1") |>
#'   add_axis("Z") |>
#'   add_axis("X") |>
#'   add_axis("8") |>
#'   add_axis("Z")
#' @export
add_axis := S7::new_generic("x")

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
    title = c(x@title, z$title),
    value = c(x@value, z$code),
    label = c(x@label, z$label),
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
    title = c(x@title, z$title),
    value = c(x@value, z$code),
    label = c(x@label, z$label),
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
    code = paste0(x@code, z$code),
    title = c(x@title, z$title),
    value = c(x@value, z$code),
    label = c(x@label, z$label),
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
    code = paste0(x@code, z$code),
    title = c(x@title, z$title),
    value = c(x@value, z$code),
    label = c(x@label, z$label),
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
    code = paste0(x@code, z$code),
    title = c(x@title, z$title),
    value = c(x@value, z$code),
    label = c(x@label, z$label),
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
  y <- order_file("code")

  Code(
    code = paste0(x@code, z$code),
    title = c(x@title, z$title),
    value = c(x@value, z$code),
    label = c(x@label, z$label),
    description = ss_(y, y$code %==% paste0(x@code, z$code))$description,
    child = NULL
  )
}
