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
    pos = prop_scalar(S7::class_integer, getter = function(self) 1L),
    title = prop_scalar(S7::class_character, getter = function(self) "Section")
  )
)

#' @noRd
System := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = S7::new_property(S7::class_integer, getter = function(self) 1:2),
    title = S7::new_property(S7::class_character, getter = function(self) {
      c("Section", "System")
    })
  )
)

#' @noRd
Table := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = S7::new_property(S7::class_integer, getter = function(self) 1:3),
    title = S7::new_property(S7::class_character, getter = function(self) {
      c("Section", "System", "Table")
    })
  )
)

#' @noRd
Row := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = S7::new_property(S7::class_integer, getter = function(self) 1:4),
    title = S7::new_property(S7::class_character, getter = function(self) {
      c("Section", "System", "Table", "Row")
    })
  )
)

#' @noRd
add_axis := S7::new_generic("x")

#' @noRd
S7::method(add_axis, Section) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }
  z <- ss_(x@child, x@child$code %==% code)
  y <- tables_file()$Tables
  System(
    value = c(x@value, z$code),
    label = c(x@label, z$label),
    child = ss_(y, y$id %iin% z$start:z$end)
  )
}

#' @noRd
S7::method(add_axis, System) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }
  z <- ss_(x@child, x@child$code %==% code)
  i <- z$start:z$end
  y <- tables_file()$Rows
  y <- ss_(y, row = if (length(i) == 1L) y$cell %==% i else y$cell %iin% i)
  Table(
    value = c(x@value, z$code),
    label = c(x@label, z$label),
    child = collapse::rsplit(y, ~row)
  )
}
