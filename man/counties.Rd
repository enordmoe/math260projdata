\name{counties}
\alias{counties}
\docType{data}
\title{US County Demographics}
\description{
Census demographic and economic measures for all US counties, with region
and population-size classifications.
}
\usage{counties}
\format{
  A data frame with 3,139 rows (one per county). Variables:
  \describe{
    \item{county}{County name (character)}
    \item{state}{Two-letter state abbreviation (factor)}
    \item{region}{Census region: \code{Northeast}, \code{Midwest}, \code{South},
    \code{West} (factor)}
    \item{metro_size}{Population class: \code{Small (<25k)},
    \code{Medium (25k-250k)}, \code{Large (>250k)} (factor)}
    \item{population}{2020 population}
    \item{median_income}{Median household income, US dollars}
    \item{pct_bachelors}{Percent of adults with a bachelor's degree or higher}
    \item{pct_hs}{Percent of adults with a high school diploma or higher}
    \item{homeownership}{Homeownership rate, percent}
    \item{median_home_value}{Median value of owner-occupied homes, US dollars}
    \item{commute_time}{Mean travel time to work, minutes}
    \item{pop_density}{Population per square mile}
  }
}
\details{
With n over 3,000, nearly any test will be statistically significant, which
makes this dataset useful for discussing the difference between statistical
and practical significance. \code{region} was derived from the state using
Census definitions and \code{metro_size} from 2020 population. The source
codes missing values as -1; these were recoded to \code{NA} (a few counties
in \code{homeownership}, \code{median_home_value}, and \code{commute_time}).
}
\section{Use in projects}{
\strong{Descriptive use recommended.} This dataset is a complete population (every U.S. county), not a sample. Summaries and graphs describe it exactly, so there is no sampling error for a confidence interval or test to measure. Use it for descriptive and regression posters; inference is meaningful only if you treat the data as a sample from a broader process, and you should explain that choice. For an inference-focused project, consider a dataset whose help page includes a \emph{Design} section describing a random sample or randomized experiment (see \code{?math260projdata}).
}
\source{
US Census Bureau QuickFacts, via the CORGIS Datasets Project
(\url{https://corgis-edu.github.io/corgis/csv/county_demographics/}). Data retrieved July 2026.
}
\examples{
boxplot(median_income ~ region, data = counties)
}
\keyword{datasets}

