#' Axes of Classification
#'
#' @param code `<chr>` alphanumeric scalar; default is `NULL`
#' @param method `"reduce"` (the default) or `"debug"`
#' @returns Altered S7 object that inherits from `<Axis>` object
#' @examples
#' construct_code("F02")
#' construct_code("3C1")
#' construct_code("3C1ZX8Z", "debug")
#' @export
construct_code <- function(code, method = "reduce") {
  check_string(code, allow_empty = FALSE)
  if (nchar(code) > 7L) {
    cli::cli_abort("{.arg code} must be between 1 & 7 characters")
  }
  if (nchar(code) == 1L) {
    return(init_axis(code))
  }

  code <- strsplit(
    code,
    split = "",
    fixed = TRUE
  ) |>
    .subset2(1L)

  switch(
    rlang::arg_match0(method, c("reduce", "debug")),
    debug = purrr::accumulate(
      code[-1L],
      add_axis,
      .init = init_axis(code[1L])
    ),
    reduce = purrr::reduce(
      code[-1L],
      add_axis,
      .init = init_axis(code[1L])
    )
  )
}

#' @noRd
init_axis := S7::new_generic("code", function(code) {
  code <- toupper(code)
  S7::S7_dispatch()
})

#' @noRd
S7::method(init_axis, S7::class_character) <- function(code) {
  SEC_CODES <- cli::cli_vec(
    procedural::SECTION[["code"]],
    style = list("vec-last" = " or ")
  )

  if (code %!in_% SEC_CODES) {
    cli::cli_abort("{.arg code} must be one of {.pkg {SEC_CODES}}")
  }

  x <- ss_(
    procedural::SECTION,
    procedural::SECTION[["code"]] %==% code
  )

  Section(
    code = x[["code"]],
    value = x[["code"]],
    label = x[["label"]],
    child = ss_(
      procedural::SYSTEM,
      procedural::SYSTEM[["section"]] %==% code,
      names(procedural::SYSTEM) %!=% "section"
    )
  )
}

#' @noRd
add_axis := S7::new_generic("x", function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }
  code <- toupper(code)
  S7::S7_dispatch()
})

#' @noRd
S7::method(add_axis, Section) <- function(x, code = NULL) {
  z <- ss_(x@child, x@child[["code"]] %==% code)

  System(
    code = p_(x@code, z[["code"]]),
    title = c_(x@title, z[["title"]]),
    value = c_(x@value, z[["code"]]),
    label = c_(x@label, z[["label"]]),
    comb = c(x@comb, collapse::fnunique(x@child[["code"]])),
    child = ss_(
      procedural::TABLE,
      procedural::TABLE[["system"]] %==% p_(x@code, z[["code"]]),
      names(procedural::TABLE) %!=% "system"
    )
  )
}

#' @noRd
S7::method(add_axis, System) <- function(x, code = NULL) {
  z <- ss_(x@child, x@child[["code"]] %==% code)

  Table(
    code = p_(x@code, z[["code"]]),
    title = c_(x@title, z[["title"]]),
    value = c_(x@value, z[["code"]]),
    label = c_(x@label, z[["label"]]),
    comb = c(x@comb, collapse::fnunique(x@child[["code"]])),
    description = z$description,
    child = ss_(
      procedural::ROW,
      procedural::ROW[["table"]] %==% p_(x@code, z[["code"]]),
      names(procedural::ROW) %!=% "table"
    )
  )
}

#' @noRd
S7::method(add_axis, Table) <- function(x, code = NULL) {
  i <- x@child[["pos"]] %==% 4L
  z <- ss_(x@child, isect_(i, x@child[["code"]] %==% code))

  Row(
    code = p_(x@code, z[["code"]]),
    title = c_(x@title, z[["title"]]),
    value = c_(x@value, z[["code"]]),
    label = c_(x@label, z[["label"]]),
    comb = c(x@comb, length(i)),
    child = ss_(
      x@child,
      isect_(
        x@child[["pos"]] %!=% 4L,
        x@child[["row"]] %==% z[["row"]]
      )
    )
  )
}

#' @noRd
S7::method(add_axis, Row) <- function(x, code = NULL) {
  i <- x@child[["pos"]] %==% 5L
  z <- ss_(x@child, isect_(i, x@child[["code"]] %==% code))
  S7::convert(
    x,
    Cell,
    code = p_(x@code, z[["code"]]),
    title = c_(x@title, z[["title"]]),
    value = c_(x@value, z[["code"]]),
    label = c_(x@label, z[["label"]]),
    comb = c(x@comb, length(i)),
    child = ss_(x@child, x@child[["pos"]] %!=% 5L)
  )
}

#' @noRd
S7::method(add_axis, Cell) <- function(x, code = NULL) {
  i <- x@child[["pos"]] %==% 6L
  z <- ss_(x@child, isect_(i, x@child[["code"]] %==% code))
  S7::convert(
    x,
    Atom,
    code = p_(x@code, z[["code"]]),
    title = c_(x@title, z[["title"]]),
    value = c_(x@value, z[["code"]]),
    label = c_(x@label, z[["label"]]),
    comb = c(x@comb, length(i)),
    child = ss_(x@child, x@child[["pos"]] %!=% 6L)
  )
}

#' @noRd
S7::method(add_axis, Atom) <- function(x, code = NULL) {
  i <- x@child[["pos"]] %==% 7L
  z <- ss_(x@child, isect_(i, x@child[["code"]] %==% code))
  Code(
    code = p_(x@code, z[["code"]]),
    title = c_(x@title, z[["title"]]),
    value = c_(x@value, z[["code"]]),
    label = c_(x@label, z[["label"]]),
    comb = c(x@comb, length(i)),
    description = ss_(
      procedural::ORDER$description,
      procedural::ORDER$code %==% p_(x@code, z[["code"]])
    )
  )
}
