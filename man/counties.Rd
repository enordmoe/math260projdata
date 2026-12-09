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
\section{Inference with population data}{
This dataset contains a whole population (every U.S. county), not a random sample from a larger one. Its summary statistics are the exact values for that population, so there is no sampling error to measure.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.
}
\source{
US Census Bureau QuickFacts, via the CORGIS Datasets Project
(\url{https://corgis-edu.github.io/corgis/csv/county_demographics/}). Data retrieved July 2026.
}
\examples{
boxplot(median_income ~ region, data = counties)
}
\keyword{datasets}

