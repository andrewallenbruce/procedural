#' @noRd
class_axis := S7::new_class(
  abstract = TRUE,
  properties = list(
    pos = S7::class_integer,
    title = S7::class_character,
    value = S7::class_any,
    label = S7::class_any,
    children = S7::class_data.frame
  )
)

#' @noRd
SectionChildren <- function(pos, value) {
  x <- process_tables()$Tables
  i <- ss_(x, isect_(x$axis %==% pos, x$code %==% value))$table
  i <- isect_(x$axis %==% 2L, x$table %iin% i)
  uniq_(ss_(x, i, c("code", "title", "label")))
}

#' @noRd
SectionLabel <- function(self) {
  LAB <- c_(
    "Medical and Surgical",
    "Obstetrics",
    "Placement",
    "Administration",
    "Measurement and Monitoring",
    "Extracorporeal or Systemic Assistance and Performance",
    "Extracorporeal or Systemic Therapies",
    "Osteopathic",
    "Other Procedures",
    "Chiropractic",
    "Imaging",
    "Nuclear Medicine",
    "Radiation Therapy",
    "Physical Rehabilitation and Diagnostic Audiology",
    "Mental Health",
    "Substance Abuse Treatment",
    "New Technology"
  )

  LAB[match_(self@value, c(0:9, "B", "C", "D", "F", "G", "H", "X"))]
}

# Section("0")
#' @noRd
Section := S7::new_class(
  parent = class_axis,
  properties = list(
    pos = prop_scalar(S7::class_integer, getter = function(self) 1L),
    title = prop_scalar(S7::class_character, getter = function(self) "Section"),
    value = prop_scalar(S7::class_character),
    label = prop_scalar(S7::class_character, getter = SectionLabel),
    child = S7::new_property(getter = function(self) {
      if (isna_(self@label) || !length(self@label)) {
        return()
      }
      SectionChildren(self@pos, self@value)
    })
  ),
  validator = function(self) {
    choices <- c(0:9, "B", "C", "D", "F", "G", "H", "X")
    if (self@value %!in% choices) {
      cli::format_inline(
        "{.pkg @value} must be one of {.pkg {choices}}."
      )
    }
  }
)
