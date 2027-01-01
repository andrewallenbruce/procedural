#' ICD-10-PCS Order File
#'
#' @format ## `pcs_order_data`
#' A data frame with 80,174 rows and 4 columns:
#' \describe{
#'   \item{order}{code order number}
#'   \item{valid}{code is valid billing code}
#'   \item{code}{ICD-10-PCS code}
#'   \item{description}{code description, long}
#'   ...
#' }
#' @keywords internal
"pcs_order_data"

#' ICD-10-PCS Tables File
#'
#' @format ## `pcs_tables_data`
#' A data frame with 34,790 rows and 5 columns:
#' \describe{
#'   \item{table}{description}
#'   \item{pos}{description}
#'   \item{title}{description}
#'   \item{code}{description}
#'   \item{label}{description}
#'   ...
#' }
#' @keywords internal
"pcs_tables_data"

#' ICD-10-PCS Definitions File: Definitions
#'
#' @format ## `pcs_definitions_data`
#' A data frame with 324 rows and 6 columns:
#' \describe{
#'   \item{entry}{Entry number}
#'   \item{section}{PCS section character}
#'   \item{axis}{PCS code position}
#'   \item{name}{PCS code position name}
#'   \item{term}{PCS code position term}
#'   \item{definition}{PCS code definition attribute}
#'   ...
#' }
#' @keywords internal
"pcs_definitions_data"

#' ICD-10-PCS Definitions File: Includes
#'
#' @format ## `pcs_includes_data`
#' A data frame with 710 rows and 6 columns:
#' \describe{
#'   \item{entry}{Entry number}
#'   \item{section}{PCS section character}
#'   \item{axis}{PCS code position}
#'   \item{name}{PCS code position name}
#'   \item{term}{PCS code position term}
#'   \item{includes}{PCS code includes attribute}
#'   ...
#' }
#' @keywords internal
"pcs_includes_data"

#' ICD-10-PCS Definitions File: Explanations
#'
#' @format ## `pcs_explanations_data`
#' A data frame with 60 rows and 6 columns:
#' \describe{
#'   \item{entry}{Entry number}
#'   \item{section}{PCS section character}
#'   \item{axis}{PCS code position}
#'   \item{name}{PCS code position name}
#'   \item{term}{PCS code position term}
#'   \item{includes}{PCS code includes attribute}
#'   ...
#' }
#' @keywords internal
"pcs_explanations_data"

#' ICD-10-PCS Definition Tables
#'
#' @format ## `table_definition`
#' A data frame with 861 rows and 6 columns:
#' \describe{
#'   \item{entry}{Entry number}
#'   \item{pos}{PCS code position}
#'   \item{title}{PCS code position name}
#'   \item{code}{PCS code position term}
#'   \item{label}{PCS code attribute category}
#'   \item{definition}{PCS code attribute description}
#'   ...
#' }
#' @keywords internal
"table_definition"

#' ICD-10-PCS Index File
#'
#' @format ## `pcs_index_data`
#' A data frame with 61,866 rows and 6 columns:
#' \describe{
#'   \item{entry}{description}
#'   \item{letter}{description}
#'   \item{term}{description}
#'   \item{field}{description}
#'   \item{value}{description}
#'   \item{source}{description}
#'   ...
#' }
#' @keywords internal
"pcs_index_data"

#' ICD-10-PCS SECTIONS
#'
#' @format ## `SECTION`
#' A data frame with 17 rows and 3 columns:
#' \describe{
#'   \item{code}{Code value}
#'   \item{label}{Code label}
#'   \item{N}{Number of children}
#'   ...
#' }
#' @keywords internal
"SECTION"

#' ICD-10-PCS SYSTEMS
#'
#' @format ## `SYSTEM`
#' A data frame with 118 rows and 5 columns:
#' \describe{
#'   \item{section}{Section code}
#'   \item{title}{Code title}
#'   \item{code}{Code value}
#'   \item{label}{Code label}
#'   \item{N}{Number of children}
#'   ...
#' }
#' @keywords internal
"SYSTEM"

#' ICD-10-PCS TABLES
#'
#' @format ## `TABLE`
#' A data frame with 918 rows and 6 columns:
#' \describe{
#'   \item{table}{Table code}
#'   \item{description}{Table description}
#'   \item{title}{Code title}
#'   \item{code}{Code value}
#'   \item{label}{Code label}
#'   \item{N}{Number of children}
#'   ...
#' }
#' @keywords internal
"TABLE"

#' ICD-10-PCS ROWS
#'
#' @format ## `ROW`
#' A data frame with 31,118 rows and 6 columns:
#' \describe{
#'   \item{table}{Table code}
#'   \item{row}{Row index}
#'   \item{pos}{Code axis position}
#'   \item{title}{Code title}
#'   \item{code}{Code value}
#'   \item{label}{Code label}
#'   ...
#' }
#' @keywords internal
"ROW"
