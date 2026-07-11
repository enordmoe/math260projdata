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
\source{
Nobel Foundation via Kaggle, TidyTuesday archive (2019-05-14),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(age_at_award ~ category, data = nobel)
}
\keyword{datasets}

