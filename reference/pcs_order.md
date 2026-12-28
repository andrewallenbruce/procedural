# PCS Code Order/Range

PCS Code Order/Range

## Usage

``` r
pcs_order(x = NULL)

pcs_range(start, end)
```

## Arguments

- x:

  description

- start, end:

  `<chr>` Full 7-character ICD-10-PCS code.

## Value

a [tibble::tibble](https://tibble.tidyverse.org/reference/tibble.html)
containing the results

## Examples

``` r
pcs_order("rows")
#> # A tibble: 11,991 × 5
#>       id row   cells start   end
#>    <int> <chr> <int> <int> <int>
#>  1     1 0016      3     1     3
#>  2     2 001U      3     4     6
#>  3     3 0020      1     7     7
#>  4     4 002E      1     8     8
#>  5     5 002U      1     9     9
#>  6     6 0050      3    10    12
#>  7     7 0051      3    13    15
#>  8     8 0052      3    16    18
#>  9     9 0056      3    19    21
#> 10    10 0057      3    22    24
#> # ℹ 11,981 more rows
pcs_order()
#> $Sections
#> # A tibble: 17 × 5
#>      end    id section systems start
#>    <int> <int> <chr>     <int> <int>
#>  1    31     1 0            31     1
#>  2    32     2 1             1    32
#>  3    34     3 2             2    33
#>  4    37     4 3             3    35
#>  5    39     5 4             2    38
#>  6    40     6 5             1    40
#>  7    41     7 6             1    41
#>  8    42     8 7             1    42
#>  9    44     9 8             2    43
#> 10    45    10 9             1    45
#> 11    68    11 B            23    46
#> 12    83    12 C            15    69
#> 13    99    13 D            16    84
#> 14   101    14 F             2   100
#> 15   102    15 G             1   102
#> 16   103    16 H             1   103
#> 17   118    17 X            15   104
#> 
#> $Systems
#> # A tibble: 118 × 5
#>       id system tables start   end
#>    <int> <chr>   <int> <int> <int>
#>  1     1 00         22     1    22
#>  2     2 01         17    23    39
#>  3     3 02         22    40    61
#>  4     4 03         18    62    79
#>  5     5 04         18    80    97
#>  6     6 05         19    98   116
#>  7     7 06         19   117   135
#>  8     8 07         19   136   154
#>  9     9 08         24   155   178
#> 10    10 09         23   179   201
#> # ℹ 108 more rows
#> 
#> $Tables
#> # A data frame: 918 × 5
#>      end    id table  rows start
#>  * <int> <int> <chr> <int> <int>
#>  1     2     1 001       2     1
#>  2     5     2 002       3     3
#>  3    32     3 005      27     6
#>  4    33     4 007       1    33
#>  5    51     5 008      18    34
#>  6    82     6 009      31    52
#>  7   109     7 00B      27    83
#>  8   140     8 00C      31   110
#>  9   158     9 00D      18   141
#> 10   163    10 00F       5   159
#> # ℹ 908 more rows
#> 
#> $Rows
#> # A tibble: 11,991 × 5
#>       id row   cells start   end
#>    <int> <chr> <int> <int> <int>
#>  1     1 0016      3     1     3
#>  2     2 001U      3     4     6
#>  3     3 0020      1     7     7
#>  4     4 002E      1     8     8
#>  5     5 002U      1     9     9
#>  6     6 0050      3    10    12
#>  7     7 0051      3    13    15
#>  8     8 0052      3    16    18
#>  9     9 0056      3    19    21
#> 10    10 0057      3    22    24
#> # ℹ 11,981 more rows
#> 
#> $Cells
#> # A tibble: 34,272 × 5
#>      end    id cell  atoms start
#>    <int> <int> <chr> <int> <int>
#>  1     4     1 00160     4     1
#>  2     8     2 00163     4     5
#>  3    12     3 00164     4     9
#>  4    15     4 001U0     3    13
#>  5    18     5 001U3     3    16
#>  6    21     6 001U4     3    19
#>  7    23     7 0020X     2    22
#>  8    25     8 002EX     2    24
#>  9    27     9 002UX     2    26
#> 10    28    10 00500     1    28
#> # ℹ 34,262 more rows
#> 
#> $Atoms
#> # A tibble: 66,287 × 5
#>      end start codes    id atom  
#>    <int> <int> <int> <int> <chr> 
#>  1    11     1    11     1 001607
#>  2    22    12    11     2 00160J
#>  3    33    23    11     3 00160K
#>  4    34    34     1     4 00160Z
#>  5    45    35    11     5 001637
#>  6    56    46    11     6 00163J
#>  7    67    57    11     7 00163K
#>  8    68    68     1     8 00163Z
#>  9    79    69    11     9 001647
#> 10    90    80    11    10 00164J
#> # ℹ 66,277 more rows
#> 
pcs_range("0G9000Z", "0G9100Z")
#> # A data frame: 10 × 3
#>       id code    description                                                    
#>    <int> <chr>   <chr>                                                          
#>  1 35581 0G9000Z Drainage of Pituitary Gland with Drainage Device, Open Approach
#>  2 35582 0G900ZX Drainage of Pituitary Gland, Open Approach, Diagnostic         
#>  3 35583 0G900ZZ Drainage of Pituitary Gland, Open Approach                     
#>  4 35584 0G9030Z Drainage of Pituitary Gland with Drainage Device, Percutaneous…
#>  5 35585 0G903ZX Drainage of Pituitary Gland, Percutaneous Approach, Diagnostic 
#>  6 35586 0G903ZZ Drainage of Pituitary Gland, Percutaneous Approach             
#>  7 35587 0G9040Z Drainage of Pituitary Gland with Drainage Device, Percutaneous…
#>  8 35588 0G904ZX Drainage of Pituitary Gland, Percutaneous Endoscopic Approach,…
#>  9 35589 0G904ZZ Drainage of Pituitary Gland, Percutaneous Endoscopic Approach  
#> 10 35590 0G9100Z Drainage of Pineal Body with Drainage Device, Open Approach    
pcs_range("0G9000Z", "10D20ZZ")
#> # A data frame: 32,968 × 3
#>       id code    description                                                    
#>    <int> <chr>   <chr>                                                          
#>  1 35581 0G9000Z Drainage of Pituitary Gland with Drainage Device, Open Approach
#>  2 35582 0G900ZX Drainage of Pituitary Gland, Open Approach, Diagnostic         
#>  3 35583 0G900ZZ Drainage of Pituitary Gland, Open Approach                     
#>  4 35584 0G9030Z Drainage of Pituitary Gland with Drainage Device, Percutaneous…
#>  5 35585 0G903ZX Drainage of Pituitary Gland, Percutaneous Approach, Diagnostic 
#>  6 35586 0G903ZZ Drainage of Pituitary Gland, Percutaneous Approach             
#>  7 35587 0G9040Z Drainage of Pituitary Gland with Drainage Device, Percutaneous…
#>  8 35588 0G904ZX Drainage of Pituitary Gland, Percutaneous Endoscopic Approach,…
#>  9 35589 0G904ZZ Drainage of Pituitary Gland, Percutaneous Endoscopic Approach  
#> 10 35590 0G9100Z Drainage of Pineal Body with Drainage Device, Open Approach    
#> # ℹ 32,958 more rows
pcs_range("0G9000Z", "0G9000Z")
#> # A data frame: 1 × 3
#>      id code    description                                                    
#>   <int> <chr>   <chr>                                                          
#> 1 35581 0G9000Z Drainage of Pituitary Gland with Drainage Device, Open Approach
try(pcs_range("0G9100Z", "0G9000Z"))
#> Error in pcs_range("0G9100Z", "0G9000Z") : 
#>   ✖ 0G9100Z (#35590) comes after 0G9000Z (#35581)
#> ℹ Did you mean `pcs_range(start = "0G9000Z", end = "0G9100Z")` ?
```
