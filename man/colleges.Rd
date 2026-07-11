\name{colleges}
\alias{colleges}
\docType{data}
\title{US College Costs and Salary Outcomes}
\description{
US colleges and universities with published tuition costs merged with
estimated alumni salaries from PayScale.
}
\usage{colleges}
\format{
  A data frame with 727 rows (one per institution). Variables:
  \describe{
    \item{institution}{Institution name (character)}
    \item{state}{State (factor)}
    \item{region}{Census region: \code{Northeast}, \code{Midwest},
    \code{South}, \code{West} (factor)}
    \item{type}{\code{Public} or \code{Private} (factor)}
    \item{degree_length}{\code{2 Year} or \code{4 Year} program (factor)}
    \item{tuition_in_state}{In-state tuition, US dollars per year}
    \item{tuition_out_state}{Out-of-state tuition, US dollars per year}
    \item{room_board}{Room and board, US dollars per year (\code{NA} if not offered)}
    \item{early_career_pay}{Median salary of alumni with 0--5 years experience, USD}
    \item{mid_career_pay}{Median salary of alumni with 10+ years experience, USD}
    \item{pct_stem}{Percent of student body in STEM fields}
  }
}
\details{
Tuition data (Chronicle of Higher Education) and salary data (PayScale) were
merged by exact institution name, so institutions with name discrepancies were
lost; the result over-represents larger, well-known schools. Salary figures
are self-reported to PayScale, a voluntary-response mechanism worth
discussing when interpreting results.
}
\source{
Chronicle of Higher Education and PayScale, via the TidyTuesday archive
(2020-03-10), \url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
plot(early_career_pay ~ tuition_out_state, data = colleges,
     col = as.integer(colleges$type))
}
\keyword{datasets}

