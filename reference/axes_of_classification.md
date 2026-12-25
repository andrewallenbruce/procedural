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
section("0")@child
#> # A data frame: 31 × 9
#>       id   pos title       system code  label                 start   end tables
#>    <int> <int> <chr>       <chr>  <chr> <chr>                 <int> <int>  <int>
#>  1     1     2 Body System 00     0     Central Nervous Syst…     1    22     22
#>  2     2     2 Body System 01     1     Peripheral Nervous S…    23    39     17
#>  3     3     2 Body System 02     2     Heart and Great Vess…    40    61     22
#>  4     4     2 Body System 03     3     Upper Arteries           62    79     18
#>  5     5     2 Body System 04     4     Lower Arteries           80    97     18
#>  6     6     2 Body System 05     5     Upper Veins              98   116     19
#>  7     7     2 Body System 06     6     Lower Veins             117   135     19
#>  8     8     2 Body System 07     7     Lymphatic and Hemic …   136   154     19
#>  9     9     2 Body System 08     8     Eye                     155   178     24
#> 10    10     2 Body System 09     9     Ear, Nose, Sinus        179   201     23
#> # ℹ 21 more rows

x <- section("0")
x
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
x <- x |> procedural:::add_axis("1")
x
#> <procedural::System>
#>  @ pos  : int [1:2] 1 2
#>  @ title: chr [1:2] "Section" "System"
#>  @ value: chr [1:2] "0" "1"
#>  @ label: chr [1:2] "Medical and Surgical" "Peripheral Nervous System"
#>  @ child: Classes ‘tbl’ and 'data.frame':    17 obs. of  9 variables:
#>  .. $ id   : int  23 24 25 26 27 28 29 30 31 32 ...
#>  .. $ pos  : int  3 3 3 3 3 3 3 3 3 3 ...
#>  .. $ title: chr  "Operation" "Operation" "Operation" "Operation" ...
#>  .. $ table: chr  "012" "015" "018" "019" ...
#>  .. $ code : chr  "2" "5" "8" "9" ...
#>  .. $ label: chr  "Change" "Destruction" "Division" "Drainage" ...
#>  .. $ start: int  356 357 380 403 449 472 495 518 519 520 ...
#>  .. $ end  : int  356 379 402 448 471 494 517 518 519 542 ...
#>  .. $ rows : int  1 23 23 46 23 23 23 1 1 23 ...
x@child
#> # A data frame: 17 × 9
#>       id   pos title     table code  label       start   end  rows
#>    <int> <int> <chr>     <chr> <chr> <chr>       <int> <int> <int>
#>  1    23     3 Operation 012   2     Change        356   356     1
#>  2    24     3 Operation 015   5     Destruction   357   379    23
#>  3    25     3 Operation 018   8     Division      380   402    23
#>  4    26     3 Operation 019   9     Drainage      403   448    46
#>  5    27     3 Operation 01B   B     Excision      449   471    23
#>  6    28     3 Operation 01C   C     Extirpation   472   494    23
#>  7    29     3 Operation 01D   D     Extraction    495   517    23
#>  8    30     3 Operation 01H   H     Insertion     518   518     1
#>  9    31     3 Operation 01J   J     Inspection    519   519     1
#> 10    32     3 Operation 01N   N     Release       520   542    23
#> 11    33     3 Operation 01P   P     Removal       543   544     2
#> 12    34     3 Operation 01Q   Q     Repair        545   567    23
#> 13    35     3 Operation 01R   R     Replacement   568   580    13
#> 14    36     3 Operation 01S   S     Reposition    581   598    18
#> 15    37     3 Operation 01U   U     Supplement    599   611    13
#> 16    38     3 Operation 01W   W     Revision      612   613     2
#> 17    39     3 Operation 01X   X     Transfer      614   625    12
x <- x |> procedural:::add_axis("2")
x
#> <procedural::Table>
#>  @ pos  : int [1:3] 1 2 3
#>  @ title: chr [1:3] "Section" "System" "Table"
#>  @ value: chr [1:3] "0" "1" "2"
#>  @ label: chr [1:3] "Medical and Surgical" "Peripheral Nervous System" "Change"
#>  @ child: List of 6
#>  .. $ 1:Classes ‘tbl’ and 'data.frame':  1 obs. of  6 variables:
#>  ..  ..$ table: int 89
#>  ..  ..$ cell : int 356
#>  ..  ..$ pos  : int 7
#>  ..  ..$ title: chr "Qualifier"
#>  ..  ..$ code : chr "Z"
#>  ..  ..$ label: chr "No Qualifier"
#>  .. $ 2:Classes ‘tbl’ and 'data.frame':  1 obs. of  6 variables:
#>  ..  ..$ table: int 189
#>  ..  ..$ cell : int 356
#>  ..  ..$ pos  : int 7
#>  ..  ..$ title: chr "Qualifier"
#>  ..  ..$ code : chr "Z"
#>  ..  ..$ label: chr "No Qualifier"
#>  .. $ 3:Classes ‘tbl’ and 'data.frame':  1 obs. of  6 variables:
#>  ..  ..$ table: int 244
#>  ..  ..$ cell : int 356
#>  ..  ..$ pos  : int 7
#>  ..  ..$ title: chr "Qualifier"
#>  ..  ..$ code : chr "Z"
#>  ..  ..$ label: chr "No Qualifier"
#>  .. $ 4:Classes ‘tbl’ and 'data.frame':  1 obs. of  6 variables:
#>  ..  ..$ table: int 322
#>  ..  ..$ cell : int 356
#>  ..  ..$ pos  : int 7
#>  ..  ..$ title: chr "Qualifier"
#>  ..  ..$ code : chr "Z"
#>  ..  ..$ label: chr "No Qualifier"
#>  .. $ 5:Classes ‘tbl’ and 'data.frame':  1 obs. of  6 variables:
#>  ..  ..$ table: int 531
#>  ..  ..$ cell : int 356
#>  ..  ..$ pos  : int 7
#>  ..  ..$ title: chr "Qualifier"
#>  ..  ..$ code : chr "Z"
#>  ..  ..$ label: chr "No Qualifier"
#>  .. $ 6:Classes ‘tbl’ and 'data.frame':  1 obs. of  6 variables:
#>  ..  ..$ table: int 859
#>  ..  ..$ cell : int 356
#>  ..  ..$ pos  : int 7
#>  ..  ..$ title: chr "Qualifier"
#>  ..  ..$ code : chr "Z"
#>  ..  ..$ label: chr "None"
x@child
#> $`1`
#> # A data frame: 1 × 6
#>   table  cell   pos title     code  label       
#>   <int> <int> <int> <chr>     <chr> <chr>       
#> 1    89   356     7 Qualifier Z     No Qualifier
#> 
#> $`2`
#> # A data frame: 1 × 6
#>   table  cell   pos title     code  label       
#>   <int> <int> <int> <chr>     <chr> <chr>       
#> 1   189   356     7 Qualifier Z     No Qualifier
#> 
#> $`3`
#> # A data frame: 1 × 6
#>   table  cell   pos title     code  label       
#>   <int> <int> <int> <chr>     <chr> <chr>       
#> 1   244   356     7 Qualifier Z     No Qualifier
#> 
#> $`4`
#> # A data frame: 1 × 6
#>   table  cell   pos title     code  label       
#>   <int> <int> <int> <chr>     <chr> <chr>       
#> 1   322   356     7 Qualifier Z     No Qualifier
#> 
#> $`5`
#> # A data frame: 1 × 6
#>   table  cell   pos title     code  label       
#>   <int> <int> <int> <chr>     <chr> <chr>       
#> 1   531   356     7 Qualifier Z     No Qualifier
#> 
#> $`6`
#> # A data frame: 1 × 6
#>   table  cell   pos title     code  label
#>   <int> <int> <int> <chr>     <chr> <chr>
#> 1   859   356     7 Qualifier Z     None 
#> 
```
