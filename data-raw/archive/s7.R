pak::pak("rconsortium/S7")

library(S7)

prop_code <- new_property(
  class = class_character,
  validator = function(value) {
    if (length(value) != 1L) {
      "must be length 1"
    } else if (nchar(value) != 7L) {
      "must be 7 characters"
    } else if (grepl("[^[0-9A-HJ-NP-Z]]*", value)) {
      "must not contain `I` or `O`"
    }
  }
)

prop_table <- new_property(
  class = class_character,
  validator = function(value) {
    if (length(value) != 1L) {
      "must be length 1"
    } else if (nchar(value) != 3L) {
      "must be 3 characters"
    }
  }
)

pcs <- new_class(
  name = "pcs",
  package = "procedural",
  properties = list(
    code = prop_code,
    split = new_property(
      class = class_vector,
      getter = function(self) splitter(self@code)
    ),
    section = new_property(
      class = class_character,
      getter = function(self) collapser(self@split[1])
    ),
    system = new_property(
      class = class_character,
      getter = function(self) collapser(self@split[2])
    ),
    operation = new_property(
      class = class_character,
      getter = function(self) collapser(self@split[3])
    ),
    region = new_property(
      class = class_character,
      getter = function(self) collapser(self@split[4])
    ),
    approach = new_property(
      class = class_character,
      getter = function(self) collapser(self@split[5])
    ),
    device = new_property(
      class = class_character,
      getter = function(self) collapser(self@split[6])
    ),
    qualifier = new_property(
      class = class_character,
      getter = function(self) collapser(self@split[7])
    ),
    table = new_property(
      class = class_character,
      getter = function(self) collapser(self@split[1:3])
    )
  )
)
# pcs@constructor
#
# x <- pcs("1155677")
#
# x@section
#
# x@section <- "0"

describe <- new_generic("describe", "x")

method(describe, pcs) <- function(x) {
  sp <- unlist(strsplit(x, ""), use.names = FALSE)

  names(sp) <- c(
    "section",
    "system",
    "operation",
    "part",
    "approach",
    "device",
    "qualifier"
  )

  tbl <- paste0(unname(sp[1:3]), collapse = "")

  return(list(code = rlang::sym(x), split = sp, table = rlang::sym(tbl)))
}


#' @noRd
SectionChildren <- function(value) {
  x <- tables_file()$Systems
  ss_(x, substr(x$system, 1L, 1L) %==% value)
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
      SectionChildren(self@value)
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
