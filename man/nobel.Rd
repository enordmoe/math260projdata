\name{nobel}
\alias{nobel}
\docType{data}
\title{Nobel Prize Laureates, 1901--2016}
\description{
Every Nobel Prize award through 2016 with the laureate's category, gender,
and age at the time of the award.
}
\usage{nobel}
\format{
  A data frame with 911 rows (one per laureate-award). Variables:
  \describe{
    \item{laureate}{Laureate or organization name (character)}
    \item{category}{Prize category: \code{Chemistry}, \code{Economics},
    \code{Literature}, \code{Medicine}, \code{Peace}, \code{Physics} (factor)}
    \item{gender}{\code{Male}, \code{Female}, or \code{Organization} (factor)}
    \item{type}{\code{Individual} or \code{Organization} (factor)}
    \item{year}{Year of the award}
    \item{age_at_award}{Laureate's age in the award year (\code{NA} for
    organizations)}
    \item{prize_share}{Number of ways the prize was split (1, 2, 3, or 4)}
  }
}
\details{
A handful of laureates appear more than once because they won more than one
prize; these are separate awards, not repeated measures of one response.
\code{prize_share} is stored as the denominator: 1 means an unshared prize.
}
\section{Inference with population data}{
This dataset contains a whole population (every Nobel Prize award through 2016), not a random sample from a larger one. Its summary statistics are the exact values for that population, so there is no sampling error to measure.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.

The dataset has 2 quantitative variables, so plan questions that make good use of its categorical variables.
}
\source{
Nobel Foundation via Kaggle, TidyTuesday archive (2019-05-14),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(age_at_award ~ category, data = nobel)
}
\keyword{datasets}

