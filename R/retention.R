#' Calculate semester-to-semester retention
#'
#' `retention` adds a boolean column to indicate if a student who was
#' enrolled in a `first_semester` enrolls again in `next_semester`.
#'
#' @param data A dataframe that has unique student-term pairs in each row.
#'  Must include columns for student and term identifier.
#' @param first_semester The term code (ie 202520, 202424, etc.) for the
#'  initial semester retained students were enrolled.
#' @param next_semester The term code (ie 202520, 202424, etc.) for the
#'  semester to check if students who were enrolled in `first_semester`
#'  were also enrolled.
#' @param pidm_col The index of the column containing student identifiers.
#'  Default is 1.
#' @param term_code_col The index of the column containing term codes.
#'  Default is 2.
#'
#' @returns The original dataframe, filtered to students enrolled in
#'  `first_semester`, mutated with an extra boolean column for retention
#'  status.
#'
#' @export
#' @examples
#' df <- data.frame(pidms = c(0, 1, 2, 0, 2),
#'              term_code = c(202420, 202420, 202420, 202520, 202520))
#' retention(df, first_semester = 202420, next_semester = 202520,
#'               pidm_col = 1, term_code_col = 2)
retention <- function(
    data,
    first_semester,
    next_semester,
    pidm_col = 1,
    term_code_col = 2
) {
    if (nrow(data) == 0) {
        stop("Input data frame is empty")
    }
    if (pidm_col < 1 | pidm_col > ncol(data)) {
        stop("pidm_col outside of data range")
    }
    if (term_code_col < 1 | term_code_col > ncol(data)) {
        stop("term_code_col outside of data range")
    }
    first_students <- data[as.vector(data[, term_code_col] == first_semester), ]
    second_students <- data[as.vector(data[, term_code_col] == next_semester), ]
    first_students |>
        dplyr::mutate(
            Retained = dplyr::pull(first_students, pidm_col) %in%
                dplyr::pull(second_students, pidm_col)
        )
}
