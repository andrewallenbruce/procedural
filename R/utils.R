#' @noRd
all_ <- function(x) {
  collapse::allv(x = x, value = TRUE)
}

#' @noRd
allNA_ <- function(x) {
  collapse::allNA(x)
}

#' @noRd
any_ <- function(x) {
  collapse::anyv(x = x, value = TRUE)
}

#' @noRd
av_ <- function(.data, ..., where = "front") {
  collapse::av(x = .data, ..., pos = where)
}

#' @noRd
`av_<-` <- function(.data, where = "front", value) {
  collapse::`av<-`(x = .data, pos = where, value = value)
}

#' @noRd
cap_ <- function(x) {
  substr(x, 1L, 1L) <- toupper(substr(x, 1L, 1L))
  return(x)
}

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

#' @noRd
corder_ <- function(
  x,
  columns = collapse::radixorder(names(x)),
  pos = "front",
  regex = FALSE,
  ...
) {
  collapse::colorderv(X = x, neworder = columns, pos = pos, regex = regex, ...)
}

#' @noRd
count_ <- function(x, ...) {
  cheapr::counts(x = x, ...)
}

#' @noRd
csum_ <- function(x, ...) {
  collapse::fcumsum(x = x, ...)
}

#' @noRd
fdf_ <- function(...) {
  collapse::qTBL(
    cheapr::fast_df(
      .args = list(...)
    )
  )
}

#' @noRd
fill_ <- function(.data, ...) {
  vctrs::vec_fill_missing(x = .data, ...)
}

#' @noRd
gv_ <- function(.data, col, what = "data", ...) {
  collapse::gv(x = .data, vars = col, return = what, ...)
}

#' @noRd
`gv_<-` <- function(.data, col, ..., value) {
  collapse::`gv<-`(x = .data, vars = col, ..., value = value)
}

#' @noRd
if_ <- function(cond, then, otherwise) {
  cheapr::if_else_(
    condition = cond,
    true = then,
    false = otherwise,
    na = NULL
  )
}

#' @noRd
isect_ <- function(x, y) {
  cheapr::intersect_(x, y, dups = FALSE)
}

#' @noRd
isna_ <- function(x) {
  cheapr::is_na(x)
}

#' @noRd
join_ <- function(
  x,
  y,
  on = NULL,
  how = "left",
  multiple = FALSE,
  ...
) {
  collapse::join(
    x = x,
    y = y,
    on = on,
    how = how,
    multiple = multiple,
    verbose = 0L,
    overid = 0L,
    ...
  )
}

#' @noRd
lead_ <- function(x, ...) {
  cheapr::lag_(x = x, n = -1L, ...)
}

#' @noRd
match_ <- function(x, tbl, ...) {
  collapse::fmatch(x = x, table = tbl, ...)
}

#' @noRd
name_ <- function(x, names = x, ...) {
  rlang::set_names(x = x, nm = names, ...)
}

#' @noRd
nrow_ <- function(x) {
  collapse::fnrow(x)
}

#' @noRd
irow_ <- function(x) {
  collapse::seq_row(x)
}

#' @noRd
p_ <- function(..., sep = "", collapse = NULL, .args = NULL) {
  cheapr::paste_(..., sep = sep, collapse = collapse, .args = .args)
}

#' @noRd
pull_ <- function(x, nm) {
  x[[nm]]
}

#' @noRd
rbind_ <- function(..., id = NULL, use_names = TRUE, fill_in = FALSE) {
  collapse::rowbind(..., idcol = id, use.names = use_names, fill = fill_in)
}

#' @noRd
replace_ <- function(x, what, with) {
  cheapr::val_replace(x, value = what, replace = with)
}

#' @noRd
rorder_ <- function(x, columns = NULL, ...) {
  collapse::roworderv(X = x, cols = columns, ...)
}

#' @noRd
runs_ <- function(.data) {
  vctrs::vec_identify_runs(x = .data)
}

#' @noRd
ss_ <- function(.data, row, col, safe = TRUE) {
  collapse::ss(x = .data, i = row, j = col, check = safe)
}

#' @noRd
un_ <- function(x) {
  unlist(x, use.names = FALSE)
}

#' @noRd
uniq_ <- function(x, ...) {
  collapse::funique(x, ...)
}

#' @noRd
whichv_ <- function(x, negate = FALSE) {
  collapse::whichv(x = x, value = TRUE, invert = negate)
}

#' @noRd
which_not_ <- function(x) {
  whichv_(x = x, negate = TRUE)
}

#' @noRd
whichNA_ <- function(x, negate = FALSE) {
  collapse::whichNA(x = x, invert = negate)
}

#' @noRd
whichnotNA_ <- function(x, negate = FALSE) {
  whichNA_(x = x, negate = TRUE)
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
