#' Axes of Classification
#'
#' @param code `<chr>` alphanumeric scalar; default is `NULL`
#' @returns tibble
#' @examples
#' section()
#'
#' system()
#'
#' table()
#'
#' @name axes_of_classification
NULL

#' @rdname axes_of_classification
#' @export
section <- function(code = NULL) {
  x <- procedural::pcs_tables
  ss_(x, x[["pos"]] %==% 1L) |>
    funique_(cols = c("pos", "title", "code", "label"))
}

#' @export
#' @rdname axes_of_classification
system <- function(code = NULL) {
  x <- procedural::pcs_tables
  ss_(x, x[["pos"]] %iin% 1:2) |>
    funique_(cols = c("pos", "title", "code", "label"))
}

#' @export
#' @rdname axes_of_classification
table <- function(code = NULL) {
  x <- procedural::pcs_tables
  ss_(x, x[["pos"]] %iin% 0:3)
}
