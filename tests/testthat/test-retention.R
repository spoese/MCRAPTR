test_that("retained students are found", {
  df <- data.frame(
    pidms = c(0, 1, 0, 1),
    term_code = c(202420, 202420, 202520, 202520)
  )

  df_out <- data.frame(
    pidms = c(0, 1),
    term_code = c(202420, 202420),
    Retained = c(TRUE, TRUE)
  )

  expect_equal(
    retention(
      df,
      first_semester = 202420,
      next_semester = 202520,
      pidm_col = 1,
      term_code_col = 2
    ),
    df_out
  )
})

test_that("no retained students handled accurately", {
  df <- data.frame(
    pidms = c(0, 1, 0, 2),
    term_code = c(202420, 202420, 202620, 202520)
  )

  df_out <- data.frame(
    pidms = c(0, 1),
    term_code = c(202420, 202420),
    Retained = c(FALSE, FALSE)
  )

  expect_equal(
    retention(
      df,
      first_semester = 202420,
      next_semester = 202520,
      pidm_col = 1,
      term_code_col = 2
    ),
    df_out
  )
})

test_that("drop outs are found", {
  df <- data.frame(
    pidms = c(0, 1, 2, 0, 2),
    term_code = c(202420, 202420, 202420, 202520, 202520)
  )

  df_out <- data.frame(
    pidms = c(0, 1, 2),
    term_code = c(202420, 202420, 202420),
    Retained = c(TRUE, FALSE, TRUE)
  )

  expect_equal(
    retention(
      df,
      first_semester = 202420,
      next_semester = 202520,
      pidm_col = 1,
      term_code_col = 2
    ),
    df_out
  )
})

test_that("only relevant semesters are used", {
  df <- data.frame(
    pidms = c(0, 1, 2, 0, 1, 2, 3, 0, 1),
    term_code = c(
      202420,
      202420,
      202420,
      202520,
      202520,
      202520,
      202520,
      202620,
      202620
    )
  )

  df_out <- data.frame(
    pidms = c(0, 1, 2),
    term_code = c(202420, 202420, 202420),
    Retained = c(TRUE, TRUE, FALSE)
  )

  expect_equal(
    retention(
      df,
      first_semester = 202420,
      next_semester = 202620,
      pidm_col = 1,
      term_code_col = 2
    ),
    df_out
  )
})

test_that("columns in different locations work fine", {
  df <- data.frame(
    m_number = c(
      "M111111111",
      "M22222222",
      "M333333333",
      "M111111111",
      "M22222222",
      "M333333333"
    ),
    pidms = c(0, 1, 2, 0, 1, 2),
    term_code = c(
      202420,
      202420,
      202420,
      202520,
      202520,
      202620
    )
  )

  df_out <- data.frame(
    m_number = c("M111111111", "M22222222", "M333333333"),
    pidms = c(0, 1, 2),
    term_code = c(
      202420,
      202420,
      202420
    ),
    Retained = c(TRUE, TRUE, FALSE)
  )

  expect_equal(
    retention(
      df,
      first_semester = 202420,
      next_semester = 202520,
      pidm_col = 2,
      term_code_col = 3
    ),
    df_out
  )
})

test_that("out-of-range indicies return an error", {
  df <- data.frame(
    pidms = c(0, 1, 0, 1),
    term_code = c(202420, 202420, 202520, 202520)
  )

  expect_error(
    retention(
      df,
      first_semester = 202420,
      next_semester = 202520,
      pidm_col = 1,
      term_code_col = 3
    ),
    "term_code_col outside of data range"
  )

  expect_error(
    retention(
      df,
      first_semester = 202420,
      next_semester = 202520,
      pidm_col = 3,
      term_code_col = 2
    ),
    "pidm_col outside of data range"
  )

  expect_error(
    retention(
      df,
      first_semester = 202420,
      next_semester = 202520,
      pidm_col = -1,
      term_code_col = 2
    ),
    "pidm_col outside of data range"
  )

  expect_error(
    retention(
      df,
      first_semester = 202420,
      next_semester = 202520,
      pidm_col = 1,
      term_code_col = 0
    ),
    "term_code_col outside of data range"
  )
})

test_that("empty data frame returns an error", {
  df <- data.frame()

  expect_error(
    retention(
      df,
      first_semester = 202420,
      next_semester = 202520,
      pidm_col = 1,
      term_code_col = 2
    ),
    "Input data frame is empty"
  )
})

test_that("missing semesters returns an error", {
  df <- data.frame(
    pidms = c(0, 1, 0, 1),
    term_code = c(202420, 202420, 202520, 202520)
  )

  expect_error(
    retention(
      df,
      first_semester = 202420
    ),
    "argument .* is missing, with no default"
  )

  expect_error(
    retention(
      df,
      next_semester = 202520
    ),
    "argument .* is missing, with no default"
  )

  expect_error(
    retention(
      df
    ),
    "argument .* is missing, with no default"
  )
})
