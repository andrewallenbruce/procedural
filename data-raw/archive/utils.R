#' @noRd
colmatch <- function(x, col) {
  collapse::fmatch(col, colnames(x), nomatch = 0L)
}

#' @noRd
cols_ <- function(x, col, negate = FALSE) {
  check_data_frame(x)
  check_character(col, allow_na = FALSE)
  check_bool(negate)

  if (length(col) == 1L) {
    return(if (negate) colnames(x) %!=% col else colnames(x) %==% col)
  }
  if (negate) colnames(x) %!iin% col else colnames(x) %iin% col
}

# slice_n(letters, n())
# slice_n(letters, c(1, n()))
# slice_n(letters, -n())
# vctrs::vec_slice(letters, vctrs::vec_size(letters))
#' @noRd
slice_n <- function(x, i, ...) {
  iquo <- substitute(i)
  size <- vctrs::vec_size(x)
  mask <- new.env(parent = parent.frame())
  mask$n <- function() size
  idx <- eval(iquo, envir = mask)
  vctrs::vec_slice(x, idx, ...)
}

#' @noRd
`slice_n<-` <- function(x, i, ..., value) {
  iquo <- substitute(i)
  size <- vctrs::vec_size(x)
  mask <- new.env(parent = parent.frame())
  mask$n <- function() size
  idx <- eval(iquo, envir = mask)
  vctrs::`vec_slice<-`(x, idx, ..., value = value)
}
