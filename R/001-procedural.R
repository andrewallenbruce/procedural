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
