# Axes of Classification

Axes of Classification

## Usage

``` r
add_axis(x, code = NULL)

as_code(x, output = "accumulate")

section(code = NULL)
```

## Arguments

- x:

  An S7 object that inherits from `<Axis>` object

- code:

  `<chr>` alphanumeric scalar; default is `NULL`

- output:

  `"reduce"` or `"accumulate"` (the default)

## Value

Altered S7 object that inherits from `<Axis>` object

## Details

Methods for `add_axis`:

- `procedural::Atom`

- `procedural::Cell`

- `procedural::Row`

- `procedural::Section`

- `procedural::System`

- `procedural::Table`

## Examples

``` r
section("0") |>
  add_axis("1") |>
  add_axis("2") |>
  add_axis("Y") |>
  add_axis("X") |>
  add_axis("0") |>
  add_axis("Z")
#> <procedural::Code>
#>  @ code       : chr "012YX0Z"
#>  @ pos        : int [1:7] 1 2 3 4 5 6 7
#>  @ value      : chr [1:7] "0" "1" "2" "Y" "X" "0" "Z"
#>  @ title      : chr [1:7] "Section" "Body System" "Operation" "Body Part" "Approach" ...
#>  @ label      : chr [1:7] "Medical and Surgical" "Peripheral Nervous System" "Change" ...
#>  @ child      : NULL
#>  @ description: chr "Change Drainage Device in Peripheral Nerve, External Approach"

as_code("3C1", "reduce")
#> <procedural::Table>
#>  @ code       : chr "3C1"
#>  @ pos        : int [1:3] 1 2 3
#>  @ value      : chr [1:3] "3" "C" "1"
#>  @ title      : chr [1:3] "Section" "Body System" "Operation"
#>  @ label      : chr [1:3] "Administration" "Indwelling Device" "Irrigation"
#>  @ child      : Classes ‘tbl’ and 'data.frame':  4 obs. of  7 variables:
#>  .. $ table: int  630 630 630 630
#>  .. $ row  : int  1 1 1 1
#>  .. $ cell : int  2517 2518 2519 2520
#>  .. $ pos  : int  4 5 6 7
#>  .. $ title: chr  "Body System / Region" "Approach" "Substance" "Qualifier"
#>  .. $ code : chr  "Z" "X" "8" "Z"
#>  .. $ label: chr  "None" "External" "Irrigating Substance" "No Qualifier"
#>  @ description: chr "Administration, Indwelling Device, Irrigation"

as_code("3C1ZX8Z")
#> [[1]]
#> <procedural::Section>
#>  @ code : chr "3"
#>  @ pos  : int 1
#>  @ value: chr "3"
#>  @ title: chr "Section"
#>  @ label: chr "Administration"
#>  @ child: Classes ‘tbl’ and 'data.frame':    3 obs. of  9 variables:
#>  .. $ id    : int  35 36 37
#>  .. $ pos   : int  2 2 2
#>  .. $ title : chr  "Body System" "Body System" "Body System"
#>  .. $ system: chr  "30" "3C" "3E"
#>  .. $ code  : chr  "0" "C" "E"
#>  .. $ label : chr  "Circulatory" "Indwelling Device" "Physiological Systems and Anatomical Regions"
#>  .. $ start : int  629 630 631
#>  .. $ end   : int  629 630 632
#>  .. $ tables: int  1 1 2
#> 
#> [[2]]
#> <procedural::System>
#>  @ code : chr "3C"
#>  @ pos  : int [1:2] 1 2
#>  @ value: chr [1:2] "3" "C"
#>  @ title: chr [1:2] "Section" "Body System"
#>  @ label: chr [1:2] "Administration" "Indwelling Device"
#>  @ child: Classes ‘tbl’ and 'data.frame':    1 obs. of  10 variables:
#>  .. $ id         : int 630
#>  .. $ pos        : int 3
#>  .. $ title      : chr "Operation"
#>  .. $ table      : chr "3C1"
#>  .. $ code       : chr "1"
#>  .. $ label      : chr "Irrigation"
#>  .. $ start      : int 11732
#>  .. $ end        : int 11732
#>  .. $ rows       : int 1
#>  .. $ description: chr "Administration, Indwelling Device, Irrigation"
#> 
#> [[3]]
#> <procedural::Table>
#>  @ code       : chr "3C1"
#>  @ pos        : int [1:3] 1 2 3
#>  @ value      : chr [1:3] "3" "C" "1"
#>  @ title      : chr [1:3] "Section" "Body System" "Operation"
#>  @ label      : chr [1:3] "Administration" "Indwelling Device" "Irrigation"
#>  @ child      : Classes ‘tbl’ and 'data.frame':  4 obs. of  7 variables:
#>  .. $ table: int  630 630 630 630
#>  .. $ row  : int  1 1 1 1
#>  .. $ cell : int  2517 2518 2519 2520
#>  .. $ pos  : int  4 5 6 7
#>  .. $ title: chr  "Body System / Region" "Approach" "Substance" "Qualifier"
#>  .. $ code : chr  "Z" "X" "8" "Z"
#>  .. $ label: chr  "None" "External" "Irrigating Substance" "No Qualifier"
#>  @ description: chr "Administration, Indwelling Device, Irrigation"
#> 
#> [[4]]
#> <procedural::Row>
#>  @ code : chr "3C1Z"
#>  @ pos  : int [1:4] 1 2 3 4
#>  @ value: chr [1:4] "3" "C" "1" "Z"
#>  @ title: chr [1:4] "Section" "Body System" "Operation" "Body System / Region"
#>  @ label: chr [1:4] "Administration" "Indwelling Device" "Irrigation" "None"
#>  @ child: Classes ‘tbl’ and 'data.frame':    3 obs. of  7 variables:
#>  .. $ table: int  630 630 630
#>  .. $ row  : int  1 1 1
#>  .. $ cell : int  2518 2519 2520
#>  .. $ pos  : int  5 6 7
#>  .. $ title: chr  "Approach" "Substance" "Qualifier"
#>  .. $ code : chr  "X" "8" "Z"
#>  .. $ label: chr  "External" "Irrigating Substance" "No Qualifier"
#> 
#> [[5]]
#> <procedural::Cell>
#>  @ code : chr "3C1ZX"
#>  @ pos  : int [1:5] 1 2 3 4 5
#>  @ value: chr [1:5] "3" "C" "1" "Z" "X"
#>  @ title: chr [1:5] "Section" "Body System" "Operation" "Body System / Region" ...
#>  @ label: chr [1:5] "Administration" "Indwelling Device" "Irrigation" "None" ...
#>  @ child: Classes ‘tbl’ and 'data.frame':    2 obs. of  7 variables:
#>  .. $ table: int  630 630
#>  .. $ row  : int  1 1
#>  .. $ cell : int  2519 2520
#>  .. $ pos  : int  6 7
#>  .. $ title: chr  "Substance" "Qualifier"
#>  .. $ code : chr  "8" "Z"
#>  .. $ label: chr  "Irrigating Substance" "No Qualifier"
#> 
#> [[6]]
#> <procedural::Atom>
#>  @ code : chr "3C1ZX8"
#>  @ pos  : int [1:6] 1 2 3 4 5 6
#>  @ value: chr [1:6] "3" "C" "1" "Z" "X" "8"
#>  @ title: chr [1:6] "Section" "Body System" "Operation" "Body System / Region" ...
#>  @ label: chr [1:6] "Administration" "Indwelling Device" "Irrigation" "None" ...
#>  @ child: Classes ‘tbl’ and 'data.frame':    1 obs. of  7 variables:
#>  .. $ table: int 630
#>  .. $ row  : int 1
#>  .. $ cell : int 2520
#>  .. $ pos  : int 7
#>  .. $ title: chr "Qualifier"
#>  .. $ code : chr "Z"
#>  .. $ label: chr "No Qualifier"
#> 
#> [[7]]
#> <procedural::Code>
#>  @ code       : chr "3C1ZX8Z"
#>  @ pos        : int [1:7] 1 2 3 4 5 6 7
#>  @ value      : chr [1:7] "3" "C" "1" "Z" "X" "8" "Z"
#>  @ title      : chr [1:7] "Section" "Body System" "Operation" "Body System / Region" ...
#>  @ label      : chr [1:7] "Administration" "Indwelling Device" "Irrigation" "None" ...
#>  @ child      : NULL
#>  @ description: chr "Irrigation of Indwelling Device using Irrigating Substance, External Approach"
#> 
```
