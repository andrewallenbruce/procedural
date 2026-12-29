#' PCS Code Addenda
#'
#' @param section `<chr>` PCS section
#' @param pos `<int>` PCS axis
#' @param code `<chr>` PCS axis
#' @param label `<chr>` PCS term
#' @returns a [tibble::tibble] containing the results
#' @examples
#' definitions(label = "drain")
#' includes(label = "drain")
#' explanations(label = "drain")
#'
#' definitions(section = "0", pos = 5)
#' definitions(section = "B", label = "fluoro")
#' includes(label = "pro")
#' explanations(pos = 3, label = "destruction")
#' @export
definitions <- function(section = NULL, pos = NULL, code = NULL, label = NULL) {
  check_number_whole(pos, allow_null = TRUE)
  check_string(section, allow_empty = FALSE, allow_null = TRUE)
  check_string(code, allow_empty = FALSE, allow_null = TRUE)
  check_string(label, allow_empty = FALSE, allow_null = TRUE)

  x <- process_definitions()

  if (!is.null(section)) {
    section <- rlang::arg_match0(section, uniq_(x[["section"]]))
    x <- ss_(x, x[["section"]] %==% section)
  }

  if (!is.null(pos)) {
    if (!rlang::is_character(pos)) {
      pos <- as.character(pos)
    }
    pos <- rlang::arg_match0(pos, as.character(uniq_(x[["pos"]])))
    x <- ss_(x, x[["pos"]] %==% as.integer(pos))
  }

  if (!is.null(code)) {
    code <- rlang::arg_match0(code, uniq_(x[["code"]]))
    x <- ss_(x, x[["code"]] %==% code)
  }

  if (!is.null(label)) {
    i <- grep(label, x[["label"]], ignore.case = TRUE, perl = TRUE)
    if (!length(i)) {
      cli::cli_abort("{.pkg label} {.val {label}} returned 0 results")
    }
    x <- ss_(x, i)
  }
  return(x)
}

#' @export
#' @rdname definitions
includes <- function(section = NULL, pos = NULL, code = NULL, label = NULL) {
  check_number_whole(pos, allow_null = TRUE)
  check_string(section, allow_empty = FALSE, allow_null = TRUE)
  check_string(code, allow_empty = FALSE, allow_null = TRUE)
  check_string(label, allow_empty = FALSE, allow_null = TRUE)

  x <- process_includes()

  if (!is.null(section)) {
    section <- rlang::arg_match0(section, uniq_(x[["section"]]))
    x <- ss_(x, x[["section"]] %==% section)
  }

  if (!is.null(pos)) {
    if (!rlang::is_character(pos)) {
      pos <- as.character(pos)
    }
    pos <- rlang::arg_match0(pos, as.character(uniq_(x[["pos"]])))
    x <- ss_(x, x[["pos"]] %==% as.integer(pos))
  }

  if (!is.null(code)) {
    code <- rlang::arg_match0(code, uniq_(x[["code"]]))
    x <- ss_(x, x[["code"]] %==% code)
  }

  if (!is.null(label)) {
    i <- grep(label, x[["label"]], ignore.case = TRUE, perl = TRUE)
    if (!length(i)) {
      cli::cli_abort("{.pkg label} {.val {label}} returned 0 results")
    }
    x <- ss_(x, i)
  }
  return(x)
}

#' @export
#' @rdname definitions
explanations <- function(
  section = NULL,
  pos = NULL,
  code = NULL,
  label = NULL
) {
  check_number_whole(pos, allow_null = TRUE)
  check_string(section, allow_empty = FALSE, allow_null = TRUE)
  check_string(code, allow_empty = FALSE, allow_null = TRUE)
  check_string(label, allow_empty = FALSE, allow_null = TRUE)

  x <- process_explanation()

  if (!is.null(section)) {
    section <- rlang::arg_match0(section, uniq_(x[["section"]]))
    x <- ss_(x, x[["section"]] %==% section)
  }

  if (!is.null(pos)) {
    if (!rlang::is_character(pos)) {
      pos <- as.character(pos)
    }
    pos <- rlang::arg_match0(pos, as.character(uniq_(x[["pos"]])))
    x <- ss_(x, x[["pos"]] %==% as.integer(pos))
  }

  if (!is.null(code)) {
    code <- rlang::arg_match0(code, uniq_(x[["code"]]))
    x <- ss_(x, x[["code"]] %==% code)
  }

  if (!is.null(label)) {
    i <- grep(label, x[["label"]], ignore.case = TRUE, perl = TRUE)
    if (!length(i)) {
      cli::cli_abort("{.pkg label} {.val {label}} returned 0 results")
    }
    x <- ss_(x, i)
  }
  return(x)
}
