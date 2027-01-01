#' Axes of Classification
#'
#' @details
#' Methods for `add_axis`:
#' `r doclisting::methods_list("add_axis")`
#'
#' Methods for `init_axis`:
#' `r doclisting::methods_list("init_axis")`
#'
#' @param x An S7 object that inherits from `<Axis>` object
#' @param code `<chr>` alphanumeric scalar; default is `NULL`
#' @param output `"reduce"` or `"accumulate"` (the default)
#' @returns Altered S7 object that inherits from `<Axis>` object
#' @examples
#' construct_code("3C1")
#' construct_code("3C1ZX8Z", "accumulate")
#' @export
construct_code <- function(x, output = "reduce") {
  check_character(x, allow_na = FALSE)
  if (nchar(x) == 1L) {
    return(init_axis(x))
  }
  x <- strsplit(x, "") |> .subset2(1L)
  switch(
    rlang::arg_match0(output, c("reduce", "accumulate")),
    accumulate = purrr::accumulate(x[-1L], add_axis, .init = init_axis(x[1L])),
    reduce = purrr::reduce(x[-1L], add_axis, .init = init_axis(x[1L]))
  )
}

#' @rdname construct_code
#' @export
init_axis := S7::new_generic("code", function(code) {
  if (is.null(code)) {
    return(code)
  }
  x <- toupper(code)

  S7::S7_dispatch()
})

#' @noRd
S7::method(init_axis, S7::class_character) <- function(code) {
  if (code %!in_% procedural::SECTION$code) {
    CODES <- cli::cli_vec(
      procedural::SECTION[["code"]],
      style = list("vec-last" = " or ")
    )
    cli::cli_abort("{.arg code} must be one of {.pkg {CODES}}")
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
      procedural::SYSTEM[["section"]] %==% code
    )
  )
}

#' @rdname construct_code
#' @export
add_axis := S7::new_generic("x", function(x, code = NULL) {
  if (is.null(code)) {
    return(x)
  }
  code <- toupper(code)

  S7::S7_dispatch()
})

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
S7::method(add_axis, Section) <- function(x, code = NULL) {
  z <- ss_(x@child, x@child$code %==% code)

  System(
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    child = ss_(
      procedural::TABLE,
      procedural::TABLE[["system"]] %==% p_(x@code, z$code),
      names(procedural::TABLE) %!=% "system"
    )
  )
}

#' @noRd
S7::method(add_axis, System) <- function(x, code = NULL) {
  z <- ss_(x@child, x@child$code %==% code)

  Table(
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    description = z$description,
    child = ss_(
      procedural::ROW,
      procedural::ROW[["table"]] %==% p_(x@code, z$code),
      names(procedural::ROW) %!=% "table"
    )
  )
}

#' @noRd
S7::method(add_axis, Table) <- function(x, code = NULL) {
  z <- ss_(
    x@child,
    isect_(
      x@child$pos %==% 4L,
      x@child$code %==% code
    )
  )

  Row(
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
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
  z <- ss_(
    x@child,
    isect_(
      x@child$pos %==% 5L,
      x@child$code %==% code
    )
  )

  S7::convert(
    x,
    Cell,
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    child = ss_(x@child, x@child$pos %!=% 5L)
  )
}

#' @noRd
S7::method(add_axis, Cell) <- function(x, code = NULL) {
  z <- ss_(
    x@child,
    isect_(
      x@child$pos %==% 6L,
      x@child$code %==% code
    )
  )

  S7::convert(
    x,
    Atom,
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    child = ss_(x@child, x@child$pos %!=% 6L)
  )
}

#' @noRd
S7::method(add_axis, Atom) <- function(x, code = NULL) {
  z <- ss_(
    x@child,
    isect_(
      x@child$pos %==% 7L,
      x@child$code %==% code
    )
  )

  Code(
    code = p_(x@code, z$code),
    title = c_(x@title, z$title),
    value = c_(x@value, z$code),
    label = c_(x@label, z$label),
    description = ss_(
      order_file("codes")$description,
      order_file("codes")$code %==% p_(x@code, z$code)
    )
  )
}
