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
  properties = list(pos = S7::new_property(getter = function(self) 1:2))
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
add_axis := S7::new_generic("x")

#' @noRd
S7::method(add_axis, Section) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }
  z <- ss_(x@child, x@child$code %==% code)
  i <- z$start:z$end
  y <- Process_Tables()
  y <- ss_(y, row = if (length(i) <= 1L) y$id %==% i else y$id %iin% i)

  System(
    code = z$system,
    title = c(x@title, z$title),
    value = c(x@value, z$code),
    label = c(x@label, z$label),
    child = y
  )
}

#' @noRd
S7::method(add_axis, System) <- function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }
  z <- ss_(x@child, x@child$code %==% code)
  y <- Process_Rows()
  y <- ss_(
    y,
    row = if (length(z$id) <= 1L) y$table %==% z$id else y$table %iin% z$id
  )

  Table(
    code = z$table,
    title = c(x@title, z$title),
    value = c(x@value, z$code),
    label = c(x@label, z$label),
    description = z$description,
    child = y
  )
}
