#' Axes of Classification
#'
#' @param code `<chr>` alphanumeric scalar; default is `NULL`
#' @returns tibble
#' @examples
#' section()
#' section("0")
#' section("0")@child
#'
#' x <- section("0")
#' x
#' x <- x |> procedural:::add_axis("1")
#' x
#' x@child
#' x <- x |> procedural:::add_axis("2")
#' x
#' x@child
#' @name axes_of_classification
NULL

#' @rdname axes_of_classification
#' @export
section <- function(code = NULL) {
  if (is.null(code)) {
    return(Process_Sections())
  }
  x <- Process_Sections()
  x <- ss_(x, x$code %==% code)
  i <- x$start:x$end
  y <- Process_Systems()
  y <- ss_(y, row = if (length(i) <= 1L) y$id %==% i else y$id %iin% i)

  Section(
    code = x$code,
    value = x$code,
    label = x$label,
    child = y
  )
}

#' @export
#' @rdname axes_of_classification
system <- function(code = NULL) {
  x <- procedural::pcs_tables
  ss_(x, x[["pos"]] %iin% 1:2) |>
    uniq_(cols = c("pos", "title", "code", "label"))
}

#' @export
#' @rdname axes_of_classification
table <- function(code = NULL) {
  x <- procedural::pcs_tables
  ss_(x, x[["pos"]] %iin% 0:3)
}
