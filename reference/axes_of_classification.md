# Axes of Classification

Axes of Classification

## Usage

``` r
section(code = NULL)

system(code = NULL)

table(code = NULL)
```

## Arguments

- code:

  `<chr>` alphanumeric scalar; default is `NULL`

## Value

tibble

## Examples

``` r
section()
#> # A tibble: 17 × 8
#>       id   pos title   code  label                           start   end systems
#>  * <int> <int> <chr>   <chr> <chr>                           <int> <int>   <int>
#>  1     1     1 Section 0     Medical and Surgical                1    31      31
#>  2     2     1 Section 1     Obstetrics                         32    32       1
#>  3     3     1 Section 2     Placement                          33    34       2
#>  4     4     1 Section 3     Administration                     35    37       3
#>  5     5     1 Section 4     Measurement and Monitoring         38    39       2
#>  6     6     1 Section 5     Extracorporeal or Systemic Ass…    40    40       1
#>  7     7     1 Section 6     Extracorporeal or Systemic The…    41    41       1
#>  8     8     1 Section 7     Osteopathic                        42    42       1
#>  9     9     1 Section 8     Other Procedures                   43    44       2
#> 10    10     1 Section 9     Chiropractic                       45    45       1
#> 11    11     1 Section B     Imaging                            46    68      23
#> 12    12     1 Section C     Nuclear Medicine                   69    83      15
#> 13    13     1 Section D     Radiation Therapy                  84    99      16
#> 14    14     1 Section F     Physical Rehabilitation and Di…   100   101       2
#> 15    15     1 Section G     Mental Health                     102   102       1
#> 16    16     1 Section H     Substance Abuse Treatment         103   103       1
#> 17    17     1 Section X     New Technology                    104   118      15
section("0") |>
  add_axis("1") |>
  add_axis("2") |>
  add_axis("Y") |>
  add_axis("X") |>
  add_axis("Z")
#> <procedural::Atom>
#>  @ code : chr "012YX"
#>  @ pos  : int [1:6] 1 2 3 4 5 6
#>  @ title: chr [1:5] "Section" "Body System" "Operation" "Body Part" "Approach"
#>  @ value: chr [1:5] "0" "1" "2" "Y" "X"
#>  @ label: chr [1:5] "Medical and Surgical" "Peripheral Nervous System" "Change" ...
#>  @ child: Classes ‘tbl’ and 'data.frame':    1 obs. of  7 variables:
#>  .. $ table: int 23
#>  .. $ row  : int 1
#>  .. $ cell : int 92
#>  .. $ pos  : int 7
#>  .. $ title: chr "Qualifier"
#>  .. $ code : chr "Z"
#>  .. $ label: chr "No Qualifier"
```
