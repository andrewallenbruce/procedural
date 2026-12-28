# PCS Code Addenda

PCS Code Addenda

## Usage

``` r
definitions(section = NULL, axis = NULL, term = NULL)

includes(section = NULL, axis = NULL, term = NULL)

explanations(section = NULL, axis = NULL, term = NULL)
```

## Arguments

- section:

  `<chr>` PCS section

- axis:

  `<int>` PCS axis

- term:

  `<chr>` PCS term

## Value

a [tibble::tibble](https://tibble.tidyverse.org/reference/tibble.html)
containing the results

## Examples

``` r
definitions(term = "drain")
#> # A data frame: 2 × 6
#>   entry section   pos title     label    definition                             
#>   <int> <chr>   <int> <chr>     <chr>    <chr>                                  
#> 1    10 0           3 Operation Drainage Taking or letting out fluids and/or ga…
#> 2   650 1           3 Operation Drainage Taking or letting out fluids and/or ga…
definitions(section = "0", axis = 5)
#> # A data frame: 7 × 6
#>   entry section   pos title    label                                  definition
#>   <int> <chr>   <int> <chr>    <chr>                                  <chr>     
#> 1   493 0           5 Approach External                               Procedure…
#> 2   494 0           5 Approach Open                                   Cutting t…
#> 3   495 0           5 Approach Percutaneous                           Entry, by…
#> 4   496 0           5 Approach Percutaneous Endoscopic                Entry, by…
#> 5   497 0           5 Approach Via Natural or Artificial Opening      Entry of …
#> 6   498 0           5 Approach Via Natural or Artificial Opening End… Entry of …
#> 7   499 0           5 Approach Via Natural or Artificial Opening Wit… Entry of …
definitions(section = "B", term = "fluoro")
#> # A data frame: 1 × 6
#>   entry section   pos title label       definition                              
#>   <int> <chr>   <int> <chr> <chr>       <chr>                                   
#> 1   735 B           3 Type  Fluoroscopy Single plane or bi-plane real time disp…


includes(term = "drain")
#> # A data frame: 2 × 6
#>   entry section   pos title     label           includes                        
#>   <int> <chr>   <int> <chr>     <chr>           <chr>                           
#> 1    10 0           3 Operation Drainage        Thoracentesis, incision and dra…
#> 2   529 0           6 Device    Drainage Device Cystostomy tube | Foley cathete…
includes(section = "0", axis = 6, term = "^art")
#> # A data frame: 3 × 6
#>   entry section   pos title  label                                      includes
#>   <int> <chr>   <int> <chr>  <chr>                                      <chr>   
#> 1   500 0           6 Device Articulating Spacer in Lower Joints        Articul…
#> 2   501 0           6 Device Artificial Sphincter in Gastrointestinal … Artific…
#> 3   502 0           6 Device Artificial Sphincter in Urinary System     AMS 800…
includes(section = "3", term = "pro")
#> # A data frame: 3 × 6
#>   entry section   pos title     label                                   includes
#>   <int> <chr>   <int> <chr>     <chr>                                   <chr>   
#> 1   682 3           6 Substance 4-Factor Prothrombin Complex Concentra… Kcentra 
#> 2   689 3           6 Substance Hematopoietic Stem/Progenitor Cells, G… OTL-101 
#> 3   700 3           6 Substance Recombinant Bone Morphogenetic Protein  Bone mo…


explanations(term = "drain")
#> # A data frame: 1 × 6
#>   entry section   pos title     label    explanation                            
#>   <int> <chr>   <int> <chr>     <chr>    <chr>                                  
#> 1    10 0           3 Operation Drainage The qualifier DIAGNOSTIC is used to id…
explanations("X", 3, "destruction")
#> # A data frame: 1 × 6
#>   entry section   pos title     label       explanation                         
#>   <int> <chr>   <int> <chr>     <chr>       <chr>                               
#> 1   946 X           3 Operation Destruction None of the body part is physically…

```
