utils::globalVariables(c(
  "entry",
  "field",
  "lid",
  "level",
  "N",
  "run",
  "term",
  "value",
  ".tbl",
  "SOURCE",
  "FIELD"
))

.onLoad <- function(...) {
  cheapr::set_threads(4L)
  collapse::set_collapse(nthreads = 4L, verbose = 0L)
  requireNamespace("pillar", quietly = TRUE)
  S7::S7_on_load()
}
.onUnload <- function(...) {
  cheapr::set_threads(2L)
  collapse::set_collapse(nthreads = 1L, verbose = 1L)
  S7::S7_on_unload()
}
S7::S7_on_build()
