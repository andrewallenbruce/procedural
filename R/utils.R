#' @noRd
all_ <- function(x) {
  collapse::allv(x = x, value = TRUE)
}

#' @noRd
all_na_ <- function(x) {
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
c0_ <- function(..., .args = NULL) {
  cheapr::c_(..., .args = .args)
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
count_ <- function(x, ...) {
  cheapr::counts(x = x, ...)
}

#' @noRd
csum_ <- function(x, ...) {
  collapse::fcumsum(x = x, ...)
}

#' @noRd
fill_ <- function(.data, ...) {
  vctrs::vec_fill_missing(x = .data, ...)
}

#' @noRd
funique_ <- function(x, ...) {
  collapse::funique(x, ...)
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
p0_ <- function(..., sep = "", collapse = NULL, .args = NULL) {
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
rorderv_ <- function(x, columns = NULL, ...) {
  collapse::roworderv(X = x, cols = columns, ...)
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
whichv_ <- function(x, negate = FALSE) {
  collapse::whichv(x = x, value = TRUE, invert = negate)
}

#' @noRd
which_na_ <- function(x, negate = FALSE) {
  collapse::whichNA(x = x, invert = negate)
}
