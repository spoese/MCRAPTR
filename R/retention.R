retention <- function(
    data,
    first_semester,
    next_semester,
    pidm_col = 1,
    term_code_col = 2
) {
    first_students <- data[as.vector(data[, term_code_col] == first_semester), ]
    second_students <- data[as.vector(data[, term_code_col] == next_semester), ]
    first_students |>
        dplyr::mutate(
            Retained = dplyr::pull(first_students, pidm_col) %in%
                dplyr::pull(second_students, pidm_col)
        )
}
