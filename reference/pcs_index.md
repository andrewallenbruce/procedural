# Search the PCS Alphabetic Index

The Alphabetic Index maps clinician-documented terminology to PCS tables
and codes.

## Usage

``` r
pcs_index(letter = NULL, term = NULL)
```

## Arguments

- letter:

  `<chr>` letter/chapter to filter to; A - Z, including 3

- term:

  `<chr>` term to search for

## Value

a [tibble::tibble](https://tibble.tidyverse.org/reference/tibble.html)
containing the results

## Details

Unlike the ICD-10-CM index, most entries do not end at a complete code.
Rather, they point to a PCS table or row (the first three or four
characters), and the coder completes the remaining characters inside
that table. Look up the term, follow it to the table, then build and
verify the full seven-character code on its code page.

## Examples

``` r
pcs_index(term = "Abdominohysterectomy")
#> # A data frame: 1 × 7
#>     row entry letter tag     value             term                 code 
#>   <int> <int> <chr>  <chr>   <chr>             <chr>                <chr>
#> 1     7     6 A      See:Row Resection, Uterus Abdominohysterectomy 0UT9 
pcs_index(term = "Attain Ability")
#> # A data frame: 2 × 7
#>     row entry letter tag       value                          term         code 
#>   <int> <int> <chr>  <chr>     <chr>                          <chr>        <chr>
#> 1  1286   236 A      Use:Table Cardiac Lead, Pacemaker in     Attain Abil… 02H  
#> 2  1289   236 A      Use:Table Cardiac Lead, Defibrillator in Attain Abil… 02H  
pcs_index(term = "arthr*")
#> # A data frame: 34 × 7
#>      row entry letter tag       value                                term  code 
#>    <int> <int> <chr>  <chr>     <chr>                                <chr> <chr>
#>  1   918   194 A      See:Table Excision, Upper Joints               Arth… 0RB  
#>  2   921   194 A      See:Table Resection, Upper Joints              Arth… 0RT  
#>  3   924   194 A      See:Table Excision, Lower Joints               Arth… 0SB  
#>  4   927   194 A      See:Table Resection, Lower Joints              Arth… 0ST  
#>  5   930   195 A      See:Table Drainage, Upper Joints               Arth… 0R9  
#>  6   933   195 A      See:Table Drainage, Lower Joints               Arth… 0S9  
#>  7   936   196 A      See:Table Fusion, Upper Joints                 Arth… 0RG  
#>  8   939   196 A      See:Table Fusion, Lower Joints                 Arth… 0SG  
#>  9   942   197 A      See:Table Plain Radiography, Skull and Facial… Arth… BN0  
#> 10   945   197 A      See:Table Plain Radiography, Non-Axial Upper … Arth… BP0  
#> # ℹ 24 more rows
pcs_index(letter = "3")
#> # A data frame: 2 × 7
#>     row entry letter tag       value                                 term  code 
#>   <int> <int> <chr>  <chr>     <chr>                                 <chr> <chr>
#> 1     1     1 3      Use       Zooplastic Tissue in Heart and Great… 3f (… NA   
#> 2     2     2 3      See:Table Activities of Daily Living Treatment… 3M(t… F08  
```
