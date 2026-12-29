#' NSFG metadata
#'
#' NSFG metadata from 2022-2023 and 2024-2025 data files, scraped from NCHS codebooks
#'
#' @format A data frame with eleven columns
#' 1. `section`: The questionnaire section
#' 2. `sub_section`: Currently not functioning
#' 3. `var_raw`: Not used, ignore
#' 4. `type`: survey type (male, female, pregnancy)
#' 5. `question`: Variable label
#' 6. `universe`: Variable universe
#' 7. `table`: Nested table of values labels and frequencies
#' 8. `notes`: Any notes in codebook
#' 9. `vartype`: raw, computed, etc.
#' 10. `varname`: Variable name
#'
#' @source https://www.cdc.gov/nchs/nsfg/documentation/2022-2023.html
#'
"NSFG_metadata"
