#' @noRd
class_axis := S7::new_class(
  abstract = TRUE,
  properties = list(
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
    pos = prop_scalar(S7::class_integer, getter = \(self) 1L),
    title = prop_scalar(S7::class_character, getter = \(self) "Section")
  )
)

#' @noRd
System := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = prop_scalar(S7::class_integer, getter = \(self) 2L),
    title = prop_scalar(S7::class_character, getter = \(self) "System")
  )
)

#' @noRd
Table := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = prop_scalar(S7::class_integer, getter = \(self) 3L),
    title = prop_scalar(S7::class_character, getter = \(self) "Table")
  )
)

#' @noRd
add_axis := S7::new_generic("x")

#' @noRd
S7::method(add_axis, Section) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x@child)
  }
  x <- ss_(x@child, x@child$code %==% code)
  y <- tables_file()$Tables
  y <- ss_(y, y$id %iin% x$start:x$end)
  System(value = x$code, label = x$label, child = y)
}

#' @noRd
S7::method(add_axis, System) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x@child)
  }
  x <- ss_(x@child, x@child$code %==% code)
  y <- tables_file()$Tables
  y <- ss_(y, y$id %iin% x$start:x$end)
  Table(value = x$code, label = x$label, child = y)
}
