# PCS Code Order & Range Finder

PCS Code Order & Range Finder

## Usage

``` r
pcs_order(profile = NULL)

pcs_range(start, end)
```

## Arguments

- profile:

  `<enum>` What to return; default is NULL

- start, end:

  `<chr>` Complete, valid ICD-10-PCS code

## Value

a [tibble::tibble](https://tibble.tidyverse.org/reference/tibble.html)
containing the results

## Examples

``` r
pcs_order("tables")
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
pcs_order("codes")
#> # A data frame: 79,256 × 3
#>       id code    description                                                    
#>  * <int> <chr>   <chr>                                                          
#>  1     1 0016070 Bypass Cerebral Ventricle to Nasopharynx with Autologous Tissu…
#>  2     2 0016071 Bypass Cerebral Ventricle to Mastoid Sinus with Autologous Tis…
#>  3     3 0016072 Bypass Cerebral Ventricle to Atrium with Autologous Tissue Sub…
#>  4     4 0016073 Bypass Cerebral Ventricle to Blood Vessel with Autologous Tiss…
#>  5     5 0016074 Bypass Cerebral Ventricle to Pleural Cavity with Autologous Ti…
#>  6     6 0016075 Bypass Cerebral Ventricle to Intestine with Autologous Tissue …
#>  7     7 0016076 Bypass Cerebral Ventricle to Peritoneal Cavity with Autologous…
#>  8     8 0016077 Bypass Cerebral Ventricle to Urinary Tract with Autologous Tis…
#>  9     9 0016078 Bypass Cerebral Ventricle to Bone Marrow with Autologous Tissu…
#> 10    10 001607A Bypass Cerebral Ventricle to Subgaleal Space with Autologous T…
#> # ℹ 79,246 more rows

pcs_range(start = "0G9000Z", end = "0G9100Z")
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
