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
av2_ <- function(.data, ..., where = "end") {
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
corder_ <- function(
  x,
  columns = collapse::radixorder(names(x)),
  pos = "front",
  regex = FALSE,
  ...
) {
  collapse::colorderv(
    X = x,
    neworder = columns,
    pos = pos,
    regex = regex,
    ...
  )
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
fill_if_ <- function(cond, then, otherwise = NA) {
  fill_(if_(cond = cond, then = then, otherwise = otherwise))
}

#' @noRd
lead_if_ <- function(cond, then, otherwise = NA) {
  lead_(if_(cond = cond, then = then, otherwise = otherwise))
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
if_ <- function(cond, then, otherwise = NA) {
  cheapr::if_else_(
    condition = cond,
    true = then,
    false = otherwise,
    na = NULL
  )
}

#' @noRd
if_na_ <- function(x, then, otherwise = NA) {
  cheapr::if_else_(
    condition = cheapr::is_na(x),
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
`pull_<-` <- function(x, nm, value) {
  x[[nm]] <- value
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
