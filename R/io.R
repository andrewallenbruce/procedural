#' @noRd
pkg_files <- function(ext = "parquet") {
  x <- system.file("extdata", package = "procedural", mustWork = TRUE)
  if (x == "") {
    stop("`extdata` directory not found")
  }
  x <- list.files(x, full.names = TRUE)
  if (length(x) == 0L) {
    stop("No files found in `extdata` directory")
  }
  # split by file path ext
  x <- split(x, sub(".*[.]([[:alnum:]]+)$", "\\1", x))
  if (!is.null(ext)) {
    i <- match_(ext, names(x))
    if (all_na_(i)) {
      stop(sprintf("No `.%s` files found", ext))
    }
    x <- x[[i]]
  }
  return(x)
}

#' @noRd
load_parquet <- function(
  profile = c(
    "index",
    "tables",
    "definitions",
    "order",
    "conversion"
  )
) {
  parq_ <- pkg_files("parquet")
  prof_ <- rlang::arg_match(profile)
  patt_ <- p0_("icd10pcs_", prof_)
  path_ <- grep(patt_, parq_, value = TRUE, perl = TRUE)
  if (length(path_) != 1L) {
    stop(sprintf("%d paths returned; Load one at a time", length(path_)))
  }
  nanoparquet::read_parquet(file = path_)
}

#' @noRd
process_order <- function() {
  x <- load_parquet("order")
  collapse::setrename(x, description_long = "description")
  gv_(av_(x, table = csum_(x$valid == 0L)), cols_(x, "description_short", TRUE))
}

#' @noRd
process_conversion <- function() {
  x <- load_parquet("conversion")
  m <- if_(isna_(x$mday_effective), x$comment, x$mday_effective)
  m <- gsub(".", "-", m, fixed = TRUE)
  m <- p0_(x$year_effective, "-", m)
  x <- av_(x, date_effective = as.Date(m, format = "%Y-%m-%d"))

  collapse::setrename(
    x,
    current_code = "current",
    prior_code = "prior",
    date_effective = "date",
    year_effective = "year"
  )

  collapse::settfmv(x, "year", as.integer)
  gv_(x, c("year", "date", "change", "current", "prior"))
}

#' @noRd
process_index <- function() {
  x <- index_init()
  list(
    none = index_no_levels(x),
    level = index_with_levels(x)
  )
}

#' @noRd
index_init <- function() {
  x <- gv_(load_parquet("index"), c("entity", "field", "value", "source"))
  # create letter/entry/term columns ----------------------------------------
  x <- av_(
    x,
    letter = fill_(if_(x$entity == "letter", x$value, NA)),
    entry = csum_(x$source == "mainTerm/title"),
    term = fill_(if_(x$source == "mainTerm/title", x$value, NA)),
    level = as.integer(if_(x$field == "level", x$value, NA))
  )

  # filter rows/remove column -----------------------------------------------
  x <- ss_(
    x,
    cheapr::intersect_(
      x$entity %!=% "letter",
      x$source %!=% "mainTerm/title",
      dups = FALSE
    ),
    cols_(x, "entity", TRUE)
  )

  av_(x, row = collapse::seq_row(x)) |>
    collapse::gby(entry) |>
    collapse::mtt(
      level = fill_(level),
      lid = csum_(field == "level"),
      lid = if_(isna_(level), NA_integer_, lid)
    ) |>
    collapse::fungroup() |>
    gv_(c(
      "row",
      "entry",
      "letter",
      "level",
      "lid",
      "field",
      "value",
      "term",
      "source"
    ))
}

#' @noRd
index_no_levels <- function(x) {
  x <- ss_(
    x,
    cheapr::intersect_(
      which_na_(x$level),
      which_na_(x$lid),
      dups = FALSE
    ),
    cols_(x, c("level", "lid", "source"), TRUE)
  )

  i <- count_(x$entry)
  i <- funique_(ss_(i, i$count > 1L)$key)

  single <- ss_(x, x$entry %!iin% i)
  multi <- ss_(x, x$entry %iin% i)

  slice_ <- \(x, what = c("use", "see"), out = FALSE) {
    x <- ss_(x, if (out) x$field %!iin% what else x$field %iin% what)

    gv_(x, "field") <- cap_(
      cheapr::val_match(
        x$field,
        "see/tab" ~ "table",
        "see/codes" ~ "row",
        "use/tab" ~ "table",
        "use/codes" ~ "row",
        .default = x$field
      )
    )

    return(x)
  }

  x <- rbind_(
    slice_(single),
    slice_(single, TRUE),
    slice_(multi),
    slice_(multi, TRUE)
  )

  collapse::setrename(x, field = "tag")
  rorderv_(x, c("row", "letter", "entry"))
}

#' @noRd
index_with_levels <- function(x) {
  x <- ss_(
    x,
    cheapr::intersect_(
      which_na_(x$level, TRUE),
      which_na_(x$lid, TRUE),
      dups = FALSE
    ),
    cols_(x, "source", TRUE)
  )

  gv_(x, "field") <- cap_(
    cheapr::val_match(
      x$field,
      "codes" ~ "Row",
      "see/tab" ~ "Table",
      "see/codes" ~ "Row",
      "use/tab" ~ "Table",
      "use/codes" ~ "Row",
      .default = x$field
    )
  )

  i4 <- funique_(ss_(x, x$level %==% 4L)$entry)
  lvl_4 <- ss_(x, x$entry %iin% i4)
  non_4 <- ss_(x, x$entry %!iin% i4)

  i3 <- funique_(ss_(non_4, non_4$level %==% 3L)$entry)
  lvl_3 <- ss_(non_4, non_4$entry %iin% i3)
  non_3 <- ss_(non_4, non_4$entry %!iin% i3)

  i2 <- funique_(ss_(non_3, non_3$level %==% 2L)$entry)
  lvl_2 <- ss_(non_3, non_3$entry %iin% i2)
  non_2 <- ss_(non_3, non_3$entry %!iin% i2)

  i1 <- funique_(ss_(non_2, non_2$level %==% 1L)$entry)
  lvl_1 <- ss_(non_2, non_2$entry %iin% i1)
  lvl_1 <- ss_(lvl_1, lvl_1$field %!=% "Level", cols_(lvl_1, "level", TRUE))

  list(
    `4` = ss_(lvl_4, lvl_4$field %!=% "Level"),
    `3` = ss_(lvl_3, lvl_3$field %!=% "Level"),
    `2` = ss_(lvl_2, lvl_2$field %!=% "Level"),
    `1` = lvl_1
  )
}

#' @noRd
process_tables2 <- function() {
  x <- load_parquet("tables")

  x <- ss_(
    x,
    x$field %!=% "definition",
    colmatch(x, c("field", "value", "entity", "source"))
  )

  gv_(x, "field") <- cheapr::val_replace(
    x$field,
    "label/code",
    "code"
  )

  collapse::setrename(x, toupper)

  x <- ss_(x, whichv_(x$ENTITY == "axis" & x$FIELD == "values", TRUE))

  x <- av_(
    x,
    .id = collapse::seq_row(x),
    .tbl = csum_(x$FIELD == "pos" & x$VALUE == "1" & x$ENTITY == "axis"),
    .head = as.integer(x$ENTITY == "axis")
  ) |>
    collapse::gby(.tbl) |>
    collapse::mtt(.row = csum_(SOURCE == "pcsRow/@codes")) |>
    collapse::gby(.row) |>
    collapse::mtt(
      .cell = cheapr::lag_(csum_(SOURCE == "pcsRow/axis/@values"), -1L)
    ) |>
    collapse::fungroup() |>
    collapse::colorderv(c(".head", ".id", ".tbl", ".row", ".cell"))

  # Tables ------------------------------------------------------------------

  heads <- ss_(x, x$.head %==% 1L, colmatch(x, c(".tbl", "FIELD", "VALUE"))) |>
    collapse::gby(.tbl) |>
    collapse::mtt(.pos = csum_(FIELD == "pos")) |>
    collapse::fungroup() |>
    collapse::colorderv(c(".tbl", ".pos"))

  heads <- cheapr::col_c(
    ss_(heads, heads$FIELD %==% "title", cols_(heads, "FIELD", TRUE)) |>
      name_(c("table", "axis", "title")),
    code = ss_(heads, heads$FIELD %==% "code")$VALUE,
    label = ss_(heads, heads$FIELD %==% "label")$VALUE
  ) |>
    collapse:::qTBL()

  # Rows|Cells --------------------------------------------------------------

  tails <- ss_(x, x$.head %==% 0L, cols_(x, c(".head", "ENTITY"), TRUE))

  ## No. of Codes in each Row

  CODES <- ss_(
    tails,
    tails$FIELD %==% "codes",
    colmatch(tails, c(".tbl", ".row", "VALUE"))
  )
  collapse::setrename(CODES, .tbl = "table", .row = "row", VALUE = "codes")
  collapse::settfmv(CODES, "codes", as.integer)

  ## No. of Values in each Cell

  VALUES <- ss_(
    tails,
    tails$FIELD %==% "values",
    colmatch(tails, c(".tbl", ".row", ".cell", "VALUE"))
  )
  collapse::setrename(
    VALUES,
    .tbl = "table",
    .row = "row",
    .cell = "cell",
    VALUE = "values"
  )
  collapse::settfmv(VALUES, "values", as.integer)

  # tails -------------------------------------------------------------------
  tails <- ss_(
    tails,
    tails$FIELD %!iin% c("codes", "values"),
    cols_(tails, "SOURCE", TRUE)
  )
  tails <- av_(tails, axis = fill_(if_(tails$FIELD == "pos", tails$VALUE, NA)))
  tails <- ss_(tails, tails$FIELD %!=% "pos")
  tails <- av_(tails, title = fill_(if_(tails$FIELD == "title", tails$VALUE, NA)))
  tails <- ss_(tails, tails$FIELD %!=% "title")
  tails <- av_(tails, code = if_(tails$FIELD == "code", tails$VALUE, NA))
  tails <- av_(
    tails,
    value = cheapr::lag_(
      if_(tails$FIELD == "value", tails$VALUE, NA),
      -1L
    )
  )
  tails <- ss_(
    tails,
    cheapr::which_not_na(tails$code),
    colmatch(
      tails,
      c(".tbl", ".row", ".cell", "axis", "title", "code", "value")
    )
  )
  collapse::settfmv(tails, "axis", as.integer)
  collapse::setrename(tails, .tbl = "table", .row = "row", .cell = "cell")

  list(Tables = heads, Rows = tails, n_CODES = CODES, n_VALS = VALUES)
}

#' @noRd
process_tables <- function(add_order = FALSE) {
  x <- load_parquet("tables")
  collapse::setrename(x, table = "record_index")
  x <- ss_(
    x,
    x$field %!iin% c("definition", "values"),
    colmatch(x, c("table", "entity", "field", "value"))
  )

  gv_(x, "field") <- cheapr::val_replace(x$field, "label/code", "code")

  x <- collapse::rsplit(x, ~table, keep.by = TRUE)
  x <- purrr::map(x, map_tables)
  x <- rbind_(x)
  collapse::setrename(x, axis = "pos")
  collapse::settfmv(x, "axis", as.integer)

  if (add_order) {
    x <- add_tables_order(x)
  }
  return(x)
}

#' @noRd
map_tables <- function(x) {
  tab <- ss_(
    x,
    x$entity %==% "axis",
    cols_(x, c("table", "entity"), TRUE)
  ) |>
    collapse::rsplit(~field) |>
    collapse::qTBL() |>
    collapse::colorderv(c("pos", "title", "code", "label"))

  grab <- \(x, n) pull_(ss_(x, x[["field"]] %==% n), "value")

  row <- av_(
    ss_(
      x,
      x$entity %!iin% c("axis", "pcsRow"),
      cols_(x, c("table", "entity"), TRUE)
    ),
    row = csum_(x$field == "pos")
  )
  # row <- av_(row, row = csum_(row$field == "pos"))
  row$field <- cheapr::val_replace(row$field, "value", "label")

  row <- collapse::rsplit(row, ~row) |>
    purrr::map(function(x) {
      cheapr::col_c(
        .args = list(
          cheapr::fast_df(
            .args = list(
              pos = grab(x, "pos"),
              title = grab(x, "title")
            )
          ),
          cheapr::fast_df(
            .args = list(
              code = grab(x, "code"),
              label = grab(x, "label")
            )
          )
        )
      )
    })

  row <- rbind_(tab, rbind_(row))
  av_(row, table = rep.int(x$table[1L], nrow_(row)))
}

#' @noRd
add_tables_order <- function(x) {
  o <- process_order()
  o <- ss_(o, o$valid %==% 0L, cols_(o, "order", TRUE))
  collapse::setrename(o, axis = "valid", label = "description")
  rbind_(x, av_(o, title = rep.int("Table", nrow_(o)))) |>
    rorderv_(c("table", "axis"))
}

#' @noRd
definitions_file <- function() {
  x <- load_parquet("definitions")

  # create section/axis/name columns ----------------------------------------
  x <- av_(
    x,
    section = fill_(
      if_(
        x$entity == "section" & x$value_kind == "attribute",
        x$value,
        NA_character_
      )
    ),
    axis = if_(
      x$entity == "axis" & x$value_kind == "attribute",
      x$value,
      NA_character_
    ),
    name = cheapr::lag_(
      if_(
        x$entity == "axis" & x$field == "title",
        x$value,
        NA_character_
      ),
      -1L
    )
  )

  x <- ss_(
    x,
    x$entity %!=% "section",
    colmatch(
      x,
      c(
        "section",
        "axis",
        "name",
        "record_index",
        "entity",
        "field",
        "value"
      )
    )
  )
  x <- collapse::rsplit(x, ~record_index)
  x <- purrr::map(x, map_definitions_file)
  x <- rbind_(x)

  x <- av_(x, entry = csum_(x$field == "value"))
  collapse::settfmv(x, "axis", as.integer)

  term <- ss_(x, x$field %==% "value", colnames(x) %!=% "field")
  collapse::setrename(term, value = "term")

  x <- join_(
    ss_(x, x$field %!=% "value"),
    term,
    on = c("entry", "section", "axis", "name"),
    multiple = TRUE
  )

  gv_(x, "field") <- cap_(x$field)
  gv_(x, c("entry", "section", "axis", "name", "term", "field", "value"))
}

#' @noRd
map_definitions_file <- function(x) {
  gv_(x, "axis") <- fill_(x$axis)
  gv_(x, "name") <- fill_(x$name)
  gv_(x, "field") <- if_(x$entity == "axis/terms/includes", "includes", x$field)

  x <- ss_(x, x$entity %!=% "axis")
  x <- av_(x, entry = x$entity == "axis/terms/title")
  x <- av_(x, run = vctrs::vec_identify_runs(x$entry))

  runs <- count_(pull_(ss_(x, x$entry), "run"))
  runs <- pull_(ss_(runs, runs$count > 1L), "key")

  xrun <- ss_(x, x$run %iin% runs)
  x <- ss_(x, x$run %!iin% runs)

  if (nrow_(xrun) > 0L) {
    x <- rbind_(
      x,
      collapse::gby(xrun, run) |>
        collapse::mtt(value = p0_(value, collapse = " | ")) |>
        funique_(cols = "run") |>
        collapse::fungroup()
    ) |>
      rorderv_("run")
  }

  gv_(x, c("run", "entry", "entity")) <- NULL
  return(x)
}

#' @noRd
process_includes <- function() {
  x <- definitions_file()
  x <- ss_(x, x$field %==% "Includes", colnames(x) %!=% "field")
  collapse::setrename(x, value = "includes")

  i <- count_(x$entry)
  i <- pull_(ss_(i, i$count > 1L), "key")

  rbind_(
    ss_(x, x$entry %!iin% i),
    ss_(x, x$entry %iin% i) |>
      collapse::gby(entry, term) |>
      collapse::mtt(includes = p0_(includes, collapse = " | ")) |>
      collapse::fungroup() |>
      funique_()
  ) |>
    rorderv_("entry")
}

#' @noRd
process_explanation <- function() {
  x <- definitions_file()
  x <- ss_(x, x$field %==% "Explanation", colnames(x) %!=% "field")
  collapse::setrename(x, value = "explanation")
  return(x)
}

#' @noRd
process_definitions <- function() {
  x <- definitions_file()
  x <- ss_(x, x$field %==% "Definition", colnames(x) %!=% "field")
  collapse::setrename(x, value = "definition")
  return(x)
}
