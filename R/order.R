#' PCS Code Order & Range Finder
#'
#' @param profile `<enum>` What to return; default is NULL
#' @param start,end `<chr>` Complete, valid ICD-10-PCS code
#' @returns a [tibble::tibble] containing the results
#' @examples
#' pcs_order("tables")
#' pcs_order("rows")
#' pcs_order("codes")
#'
#' pcs_range(start = "0G9000Z", end = "0G9100Z")
#' pcs_range("0G9000Z", "10D20ZZ")
#' pcs_range("0G9000Z", "0G9000Z")
#' try(pcs_range("0G9100Z", "0G9000Z"))
#' @name order_range
NULL

#' @rdname order_range
#' @export
pcs_order <- function(profile = NULL) {
  if (!is.null(profile)) {
    v <- c("sections", "systems", "tables", "rows", "cells", "atoms", "codes")
    profile <- rlang::arg_match(profile, v)

    if (profile == "codes") {
      return(order_file("codes"))
    }
  }
  process_order(profile = profile)
}

#' @rdname order_range
#' @export
pcs_range <- function(start, end) {
  check_string(start, allow_empty = FALSE)
  check_string(end, allow_empty = FALSE)

  if (any_(nchar(c_(start, end)) < 7L)) {
    cli::cli_abort("Both {.pkg start} and {.pkg end} must be 7 characters.")
  }

  x <- pcs_order("codes")
  o <- name_(c_(start, end), c("start", "end"))
  i <- match_(o, x[["code"]])

  if (anyNA(i)) {
    cli::cli_abort("{.pkg {names(o[whichNA_(i)])}} returned 0 results.")
  }

  ix <- diff(i)

  if (ix < 0L) {
    cli::cli_abort(
      c(
        "x" = "{.pkg {start}} {.emph (#{i[1]})} comes after {.pkg {end}} {.emph (#{i[2]})}",
        "i" = "Did you mean {.code pcs_range(start = {.val {end}}, end = {.val {start}})} ?"
      )
    )
  }

  if (ix == 0L) {
    return(ss_(x, i[1L]))
  }

  ss_(x, i[1L]:i[2L])
}
