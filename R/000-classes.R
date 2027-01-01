#' @noRd
prop_constant <- function(value) {
  S7::new_property(getter = function(self, name) value)
}

#' @noRd
Axis := S7::new_class(
  abstract = TRUE,
  properties = list(
    code = S7::class_character,
    pos = S7::class_integer,
    value = S7::class_any,
    title = S7::class_character,
    label = S7::class_any,
    comb = S7::class_integer
  )
)

#' @noRd
Parent := S7::new_class(
  parent = Axis,
  abstract = TRUE,
  properties = list(
    child = S7::class_any
  )
)

#' @noRd
Section := S7::new_class(
  parent = Parent,
  properties = list(
    pos = prop_constant(1L),
    title = prop_constant("Section"),
    comb = prop_constant(17L)
  )
)

#' @noRd
System := S7::new_class(
  parent = Parent,
  properties = list(pos = prop_constant(1:2))
)

#' @noRd
Table := S7::new_class(
  parent = Parent,
  properties = list(
    pos = prop_constant(1:3),
    description = S7::class_character
  )
)

#' @noRd
Row := S7::new_class(
  parent = Parent,
  properties = list(pos = prop_constant(1:4))
)

#' @noRd
Cell := S7::new_class(
  parent = Row,
  properties = list(pos = prop_constant(1:5))
)

#' @noRd
Atom := S7::new_class(
  parent = Cell,
  properties = list(
    pos = prop_constant(1:6)
  )
)

#' @noRd
Code := S7::new_class(
  parent = Axis,
  properties = list(
    pos = prop_constant(1:7),
    description = S7::class_character
  )
)
