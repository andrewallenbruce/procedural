# PCS Code Addenda

PCS Code Addenda

## Usage

``` r
definitions(section = NULL, pos = NULL, code = NULL, label = NULL)

includes(section = NULL, pos = NULL, code = NULL, label = NULL)

explanations(section = NULL, pos = NULL, code = NULL, label = NULL)
```

## Arguments

- section:

  `<chr>` PCS section

- pos:

  `<int>` PCS axis

- code:

  `<chr>` PCS axis

- label:

  `<chr>` PCS term

## Value

a [tibble::tibble](https://tibble.tidyverse.org/reference/tibble.html)
containing the results

## Examples

``` r
definitions(label = "drain")
#> # A data frame: 2 × 6
#>   section   pos code  title     label    definition                             
#>   <chr>   <int> <chr> <chr>     <chr>    <chr>                                  
#> 1 0           3 9     Operation Drainage Taking or letting out fluids and/or ga…
#> 2 1           3 9     Operation Drainage Taking or letting out fluids and/or ga…
includes(label = "drain")
#> # A data frame: 1 × 6
#>   section   pos code  title     label    includes                            
#>   <chr>   <int> <chr> <chr>     <chr>    <chr>                               
#> 1 0           3 9     Operation Drainage Thoracentesis, incision and drainage
explanations(label = "drain")
#> # A data frame: 1 × 6
#>   section   pos code  title     label    explanation                            
#>   <chr>   <int> <chr> <chr>     <chr>    <chr>                                  
#> 1 0           3 9     Operation Drainage The qualifier DIAGNOSTIC is used to id…

definitions(section = "0", pos = 5)
#> # A data frame: 7 × 6
#>   section   pos code  title    label                                  definition
#>   <chr>   <int> <chr> <chr>    <chr>                                  <chr>     
#> 1 0           5 X     Approach External                               Procedure…
#> 2 0           5 0     Approach Open                                   Cutting t…
#> 3 0           5 3     Approach Percutaneous                           Entry, by…
#> 4 0           5 4     Approach Percutaneous Endoscopic                Entry, by…
#> 5 0           5 7     Approach Via Natural or Artificial Opening      Entry of …
#> 6 0           5 8     Approach Via Natural or Artificial Opening End… Entry of …
#> 7 0           5 F     Approach Via Natural or Artificial Opening Wit… Entry of …
definitions(section = "B", label = "fluoro")
#> # A data frame: 1 × 6
#>   section   pos code  title label       definition                              
#>   <chr>   <int> <chr> <chr> <chr>       <chr>                                   
#> 1 B           3 1     Type  Fluoroscopy Single plane or bi-plane real time disp…
includes(label = "pro")
#> # A data frame: 4 × 6
#>   section   pos code  title          label                              includes
#>   <chr>   <int> <chr> <chr>          <chr>                              <chr>   
#> 1 F           5 NA    Type Qualifier Perceptual Processing (Treatment)  Include…
#> 2 F           5 8     Type Qualifier Prosthesis                         Limb pr…
#> 3 F           5 6     Type Qualifier Sensory Awareness/Processing/Inte… Include…
#> 4 F           5 NA    Type Qualifier Voice Prosthetic (Treatment)       Include…
explanations(pos = 3, label = "destruction")
#> # A data frame: 2 × 6
#>   section   pos code  title     label       explanation                         
#>   <chr>   <int> <chr> <chr>     <chr>       <chr>                               
#> 1 0           3 5     Operation Destruction None of the body part is physically…
#> 2 X           3 5     Operation Destruction None of the body part is physically…
```
