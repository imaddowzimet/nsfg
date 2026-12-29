
<!-- README.md is generated from README.Rmd. Please edit that file -->

<!-- badges: start -->

![badge](./hex-nsfg.png) <!-- badges: end -->

The `nsfg` package is meant to help facilitate downloading and using
recent data releases from the [National Survey of Family Growth
(NSFG)](https://www.cdc.gov/nchs/nsfg/index.html), which is an
incredible (and very long-running) survey on the sexual and reproductive
health of men and women in the United States. It has functions for
downloading the male, female and pregnancy files from the 2022-2023 and
2024-2025 releases of the NSFG; more usefully, it applies value labels
to each variable using scraped data from published NSFG codebooks
(available at the link above, or compiled into an unofficial searchable
codebook [here](https://nsfgcodebook.netlify.app/)). Note that this
package is not affiliated with the NSFG or NCHS and is meant as a
helpful reference tool; users should always consult official
documentation at cdc.gov/nchs/nsfg/index.htm

## Installation

You can install the development version of nsfg from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("imaddowzimet/nsfg")
```

## Downloading data and adding value labels

There is essentially currently just one function in this package:
`label_nsfg`. Choose the year you are interested in (“2022-2023” or
“2024-2025”), and the specific data (“MALE”, “FEMALE”, “PREGNANCY”); the
function will download the data from the NSFG website and then apply
value labels (using the `labelled` package). These value labels should
carry over into SPSS, SAS or Stata if the dataset is later exported in
those formats.

``` r
library(nsfg)
label_NSFG(year_data = "2022-2023", type_data = "MALE")
```

## Future plans

As I have time, I’d like to add some simple functions for appending data
releases (across survey types and years), along with warnings when value
labels conflict across years or between the male and female surveys
(which can end up being a subtle source of errors). Exercise caution
when appending releases and always cross-reference these labels with
official documentation for variables used in public analyses.
