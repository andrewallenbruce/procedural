utils::globalVariables(c(
  "entity",
  "entry",
  "field",
  "lid",
  "level",
  "term",
  "value",
  "source"
))

.onLoad <- function(...) {
  cheapr::set_threads(8L)
  collapse::set_collapse(nthreads = 8L, verbose = 0L)
  requireNamespace("pillar", quietly = TRUE)
  S7::S7_on_load()
}
.onUnload <- function(...) {
  cheapr::set_threads(2L)
  collapse::set_collapse(nthreads = 1L, verbose = 1L)
  S7::S7_on_unload()
}
S7::S7_on_build()
