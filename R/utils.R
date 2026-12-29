#' download_nsfg
#' Downloads NSFG files for a given year and dataset type (does not include data releases prior to 2022)
#' @param year Survey year
#' @param type Male, Female or Pregnancy files
#'
#' @returns a tibble
#'
#' @export
#' @examples
#' download_nsfg(year = "2024-2025", type = "MALE")
download_nsfg <- function(
  year = c("2022-2023", "2024-2025"),
  type = c("MALE", "FEMALE", "PREGNANCY")
) {
  if (year == "2022-2023" & type == "FEMALE") {
    temp <- haven::read_sas(
      "https://ftp.cdc.gov/pub/Health_Statistics/NCHS/NSFG/NSFG-2022-2023-FemRespPUFData.sas7bdat"
    )
  }
  if (year == "2022-2023" & type == "MALE") {
    temp <- haven::read_sas(
      "https://ftp.cdc.gov/pub/Health_Statistics/NCHS/NSFG/NSFG-2022-2023-MaleRespPUFData.sas7bdat"
    )
  }
  if (year == "2022-2023" & type == "PREGNANCY") {
    temp <- haven::read_sas(
      "https://ftp.cdc.gov/pub/Health_Statistics/NCHS/NSFG/NSFG-2022-2023-FemPregPUFData.sas7bdat"
    )
  }
  if (year == "2024-2025" & type == "FEMALE") {
    temp <- haven::read_sas(
      "https://ftp.cdc.gov/pub/Health_Statistics/NCHS/NSFG/NSFG_2024_2025_FemRespPUFData.sas7bdat"
    )
  }
  if (year == "2024-2025" & type == "MALE") {
    temp <- haven::read_sas(
      "https://ftp.cdc.gov/pub/Health_Statistics/NCHS/NSFG/NSFG_2024_2025_MaleRespPUFData.sas7bdat"
    )
  }
  if (year == "2024-2025" & type == "PREGNANCY") {
    temp <- haven::read_sas(
      "https://ftp.cdc.gov/pub/Health_Statistics/NCHS/NSFG/NSFG_2024_2025_FemPregPUFData.sas7bdat"
    )
  }
  return(temp)
}

#' label_nsfg
#'
#' @param year_data Survey year
#' @param type_data Male, Female or Pregnancy files
#'
#' @returns A tiible with value labels
#'
#' @export
#' @examples
#' label_NSFG(year_data = "2022-2023", type_data = "MALE")
label_NSFG <- function(
  year_data = c("2022-2023", "2024-2025"),
  type_data = c("MALE", "FEMALE", "PREGNANCY")
) {
  data(NSFG_metadata, envir = environment())
  temp <- download_nsfg(year = year_data, type = type_data)
  value_labels <- NSFG_metadata |>
    dplyr::filter(
      year == year_data &
        type == stringr::str_to_sentence(type_data)
    ) |>
    tidyr::unnest(cols = c(table)) |>
    dplyr::select(varname, name, value) |>
    dplyr::mutate(value = suppressWarnings(as.numeric(value))) |>
    dplyr::filter(value != "Total" & !is.na(name) & !is.na(value)) |>
    labelled::dictionary_to_value_labels(
      names_from = varname,
      values_from = value,
      labels_from = name,
      data = temp
    )
  temp <- temp |>
    labelled::set_value_labels(.labels = value_labels)
  return(temp)
}
