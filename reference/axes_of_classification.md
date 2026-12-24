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
section("0")
#> <procedural::Section>
#>  @ pos  : int 1
#>  @ title: chr "Section"
#>  @ value: chr "0"
#>  @ label: chr "Medical and Surgical"
#>  @ child: Classes ‘tbl’ and 'data.frame':    31 obs. of  9 variables:
#>  .. $ id    : int  1 2 3 4 5 6 7 8 9 10 ...
#>  .. $ pos   : int  2 2 2 2 2 2 2 2 2 2 ...
#>  .. $ title : chr  "Body System" "Body System" "Body System" "Body System" ...
#>  .. $ system: chr  "00" "01" "02" "03" ...
#>  .. $ code  : chr  "0" "1" "2" "3" ...
#>  .. $ label : chr  "Central Nervous System and Cranial Nerves" "Peripheral Nervous System" "Heart and Great Vessels" "Upper Arteries" ...
#>  .. $ start : int  1 23 40 62 80 98 117 136 155 179 ...
#>  .. $ end   : int  22 39 61 79 97 116 135 154 178 201 ...
#>  .. $ tables: int  22 17 22 18 18 19 19 19 24 23 ...

system()
#> # A tibble: 84 × 5
#>    table   pos title       code  label                                    
#>    <int> <int> <chr>       <chr> <chr>                                    
#>  1     1     1 Section     0     Medical and Surgical                     
#>  2     1     2 Body System 0     Central Nervous System and Cranial Nerves
#>  3    23     2 Body System 1     Peripheral Nervous System                
#>  4    40     2 Body System 2     Heart and Great Vessels                  
#>  5    62     2 Body System 3     Upper Arteries                           
#>  6    80     2 Body System 4     Lower Arteries                           
#>  7    98     2 Body System 5     Upper Veins                              
#>  8   117     2 Body System 6     Lower Veins                              
#>  9   136     2 Body System 7     Lymphatic and Hemic Systems              
#> 10   155     2 Body System 8     Eye                                      
#> # ℹ 74 more rows

table()
#> # A tibble: 3,672 × 5
#>    table   pos title       code  label                                          
#>    <int> <int> <chr>       <chr> <chr>                                          
#>  1     1     0 Table       001   Central Nervous System and Cranial Nerves, Byp…
#>  2     1     1 Section     0     Medical and Surgical                           
#>  3     1     2 Body System 0     Central Nervous System and Cranial Nerves      
#>  4     1     3 Operation   1     Bypass                                         
#>  5     2     0 Table       002   Central Nervous System and Cranial Nerves, Cha…
#>  6     2     1 Section     0     Medical and Surgical                           
#>  7     2     2 Body System 0     Central Nervous System and Cranial Nerves      
#>  8     2     3 Operation   2     Change                                         
#>  9     3     0 Table       005   Central Nervous System and Cranial Nerves, Des…
#> 10     3     1 Section     0     Medical and Surgical                           
#> # ℹ 3,662 more rows
```
