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
