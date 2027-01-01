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

#' @noRd
prop_scalar <- function(
  class,
  getter = NULL,
  setter = NULL,
  default = NULL
) {
  S7::new_property(
    class,
    getter = getter,
    setter = setter,
    validator = function(value) {
      if (!rlang::is_scalar_atomic(value)) {
        "must be a scalar atomic"
      }
    },
    default = default
  )
}

#' @noRd
prop_integer <- S7::new_property(
  S7::class_integer,
  setter = function(self, name, value) {
    S7::prop(self, name) <- as.integer(value)
    self
  }
)

#' @noRd
prop_list_of <- function(
  class,
  names = c("any", "all", "none")
) {
  force(class)
  names <- rlang::arg_match(names)

  S7::new_property(
    class = S7::class_list,
    validator = function(value) {
      for (i in seq_along(value)) {
        val <- value[[i]]
        if (!S7::S7_inherits(val, class)) {
          return(paste0(
            "must be a list of <",
            class@name,
            ">s. ",
            "Element ",
            i,
            " is ",
            obj_type_friendly(val),
            "."
          ))
        }
      }
      if (names == "all" && any(rlang::names2(value) == "")) {
        "must be a named list."
      } else if (names == "none" && any(rlang::names2(value) != "")) {
        "must be an unnamed list."
      }
    }
  )
}

#' @noRd
class_string <- prop_scalar(
  S7::class_character,
  default = NA_character_
)

#' @noRd
Enum := S7::new_class(
  abstract = TRUE,
  properties = list(
    value = class_string,
    variants = S7::class_character
  ),
  validator = function(self) {
    if (cheapr::is_na(self@value)) {
      "@value must not be NA"
    }
    if (self@value %!in_% self@variants) {
      cli::format_inline("@value must be one of {.val {self@variants}}")
    }
  }
)

#' @noRd
new_enum <- function(name, variants, default = NULL) {
  check_string(name, allow_empty = FALSE)
  check_character(variants)
  check_string(default, allow_na = FALSE, allow_null = TRUE)

  if (length(variants) == 0L) {
    cli::cli_abort("{.arg variants} must contain at least one value.")
  }
  if (anyDuplicated(variants)) {
    cli::cli_abort("{.arg variants} must be unique.")
  }

  if (!rlang::is_null(default)) {
    if (cheapr::is_na(default) || default %!in_% variants) {
      cli::cli_abort("{.arg default} must be one of {.val {variants}}.")
    }
  }

  S7::new_class(
    name,
    parent = Enum,
    package = "procedural",
    properties = list(
      value = class_string,
      variants = S7::new_property(
        S7::class_character,
        default = rlang::expr(variants)
      )
    ),
    constructor = rlang::new_function(
      args = if (rlang::is_null(default)) {
        rlang::pairlist2(value = )
      } else {
        rlang::pairlist2(value = default)
      },
      body = rlang::expr({
        S7::new_object(
          S7::S7_object(),
          value = value,
          variants = variants
        )
      }),
      env = rlang::current_env()
    )
  )
}
