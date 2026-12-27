# Add Axis Value

Add Axis Value

## Usage

``` r
add_axis(x, ...)
```

## Arguments

- x:

  An S7 object that inherits from `<Axis>` object

- ...:

  dots

## Value

An altered S7 object that inherits from `<Axis>` object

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
section("3") |>
  add_axis("C") |>
  add_axis("1") |>
  add_axis("Z") |>
  add_axis("X") |>
  add_axis("8") |>
  add_axis("Z")
#> <procedural::Code>
#>  @ code       : chr "3C1ZX8Z"
#>  @ pos        : int [1:7] 1 2 3 4 5 6 7
#>  @ value      : chr [1:7] "3" "C" "1" "Z" "X" "8" "Z"
#>  @ title      : chr [1:7] "Section" "Body System" "Operation" "Body System / Region" ...
#>  @ label      : chr [1:7] "Administration" "Indwelling Device" "Irrigation" "None" ...
#>  @ child      : NULL
#>  @ description: chr "Irrigation of Indwelling Device using Irrigating Substance, External Approach"
```
