
<!-- README.md is generated from README.Rmd. Please edit that file -->

# mcraptr

<!-- badges: start -->

<!-- badges: end -->

The goal of mcraptr is to allow research analysts in the Office of
Institutional Reasearch and Effectiveness at Montgomery College to have
access to a suite of functions that are used regularly by said analysts.

## Installation

You can install the development version of mcraptr from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("spoese/mcraptr")
```

## Example

This is a basic example which shows you how to find retention rates for
a group of students:

``` r
library(mcraptr)

students <- data.frame(
  pidm = c(
    12345,
    23456,
    34567,
    45678,
    56789,
    12345,
    34567,
    45678,
    23456,
    67890
  ),
  term_code = c(
    202420,
    202420,
    202420,
    202420,
    202420,
    202520,
    202520,
    202520,
    202530,
    202620
  ),
  student_type = c(
    "New",
    "Continuing",
    "New",
    "New",
    "Continuing",
    "Continuing",
    "Continuing",
    "Continuing",
    "Continuing",
    "New"
  )
)

ret_students <- retention(
  students,
  first_semester = 202420,
  next_semester = 202520
)
ret_students
#>    pidm term_code student_type Retained
#> 1 12345    202420          New     TRUE
#> 2 23456    202420   Continuing    FALSE
#> 3 34567    202420          New     TRUE
#> 4 45678    202420          New     TRUE
#> 5 56789    202420   Continuing    FALSE
```

To determine actual retention rates, simply take the average of the
Retained column.

``` r
mean(ret_students$Retained)
#> [1] 0.6
```

A common task is to take a list of students and only find whether
**new** students were retained. Since `retention` returns the same
columns as the input object, you can filter afterwards without losing
the information needed when applying the function itself.

``` r
ret_students |>
  dplyr::filter(student_type == "New") |>
  dplyr::pull(Retained) |>
  mean()
#> [1] 1
```
