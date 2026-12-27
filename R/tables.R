#' Axes of Classification
#'
#' @param code `<chr>` alphanumeric scalar; default is `NULL`
#' @returns tibble
#' @examples
#' section()
#'
#' section("0") |>
#'   add_axis("1") |>
#'   add_axis("2") |>
#'   add_axis("Y") |>
#'   add_axis("X") |>
#'   add_axis("0") |>
#'   add_axis("Z")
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

  Section(
    code = x$code,
    value = x$code,
    label = x$label,
    child = ss_(
      y,
      row = if (length(i) <= 1L) {
        y$id %==% i
      } else {
        y$id %iin% i
      }
    )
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
