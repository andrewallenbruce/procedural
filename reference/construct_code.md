# Axes of Classification

Axes of Classification

## Usage

``` r
construct_code(x, output = "reduce")

init_axis(code)

add_axis(x, code = NULL)
```

## Arguments

- x:

  An S7 object that inherits from `<Axis>` object

- output:

  `"reduce"` or `"accumulate"` (the default)

- code:

  `<chr>` alphanumeric scalar; default is `NULL`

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

Methods for `init_axis`:

- `character`

## Examples

``` r
construct_code("3C1")
#> <procedural::Table>
#>  @ code       : chr "3C1"
#>  @ pos        : int [1:3] 1 2 3
#>  @ value      : chr [1:3] "3" "C" "1"
#>  @ title      : chr [1:3] "Section" "Body System" "Operation"
#>  @ label      : chr [1:3] "Administration" "Indwelling Device" "Irrigation"
#>  @ child      : Classes ‘tbl’ and 'data.frame':  4 obs. of  5 variables:
#>  .. $ row  : int  1 1 1 1
#>  .. $ pos  : int  4 5 6 7
#>  .. $ title: chr  "Body System / Region" "Approach" "Substance" "Qualifier"
#>  .. $ code : chr  "Z" "X" "8" "Z"
#>  .. $ label: chr  "None" "External" "Irrigating Substance" "No Qualifier"
#>  @ description: chr "Administration, Indwelling Device, Irrigation"
construct_code("3C1ZX8Z", "accumulate")
#> [[1]]
#> <procedural::Section>
#>  @ code : chr "3"
#>  @ pos  : int 1
#>  @ value: chr "3"
#>  @ title: chr "Section"
#>  @ label: chr "Administration"
#>  @ child: Classes ‘tbl’ and 'data.frame':    3 obs. of  5 variables:
#>  .. $ section: chr  "3" "3" "3"
#>  .. $ title  : chr  "Body System" "Body System" "Body System"
#>  .. $ code   : chr  "0" "C" "E"
#>  .. $ label  : chr  "Circulatory" "Indwelling Device" "Physiological Systems and Anatomical Regions"
#>  .. $ N      : int  1 1 2
#> 
#> [[2]]
#> <procedural::System>
#>  @ code : chr "3C"
#>  @ pos  : int [1:2] 1 2
#>  @ value: chr [1:2] "3" "C"
#>  @ title: chr [1:2] "Section" "Body System"
#>  @ label: chr [1:2] "Administration" "Indwelling Device"
#>  @ child: Classes ‘tbl’ and 'data.frame':    1 obs. of  5 variables:
#>  .. $ description: chr "Administration, Indwelling Device, Irrigation"
#>  .. $ title      : chr "Operation"
#>  .. $ code       : chr "1"
#>  .. $ label      : chr "Irrigation"
#>  .. $ N          : int 1
#> 
#> [[3]]
#> <procedural::Table>
#>  @ code       : chr "3C1"
#>  @ pos        : int [1:3] 1 2 3
#>  @ value      : chr [1:3] "3" "C" "1"
#>  @ title      : chr [1:3] "Section" "Body System" "Operation"
#>  @ label      : chr [1:3] "Administration" "Indwelling Device" "Irrigation"
#>  @ child      : Classes ‘tbl’ and 'data.frame':  4 obs. of  5 variables:
#>  .. $ row  : int  1 1 1 1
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
#>  @ child: Classes ‘tbl’ and 'data.frame':    3 obs. of  5 variables:
#>  .. $ row  : int  1 1 1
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
#>  @ child: Classes ‘tbl’ and 'data.frame':    2 obs. of  5 variables:
#>  .. $ row  : int  1 1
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
#>  @ child: Classes ‘tbl’ and 'data.frame':    1 obs. of  5 variables:
#>  .. $ row  : int 1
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
#>  @ description: chr "Irrigation of Indwelling Device using Irrigating Substance, External Approach"
#> 
```
