\name{coffee}
\alias{coffee}
\docType{data}
\title{Professional Coffee Quality Ratings}
\description{
Arabica and robusta coffee lots graded by certified tasters for the Coffee
Quality Institute, with sensory scores, growing altitude, and origin.
}
\usage{coffee}
\format{
  A data frame with 1,337 rows (one per graded coffee lot). Variables:
  \describe{
    \item{country}{Country of origin (factor)}
    \item{process}{Processing method: \code{Washed / Wet}, \code{Natural / Dry},
    or \code{Other/Unknown} (factor)}
    \item{color}{Bean color: \code{Green}, \code{Bluish-Green}, \code{Blue-Green},
    or \code{Unknown} (factor)}
    \item{aroma}{Aroma score (0--10)}
    \item{flavor}{Flavor score (0--10)}
    \item{aftertaste}{Aftertaste score (0--10)}
    \item{acidity}{Acidity score (0--10)}
    \item{body}{Body score (0--10)}
    \item{balance}{Balance score (0--10)}
    \item{total_score}{Total cup points (0--100), the sum of ten component scores}
    \item{altitude}{Mean growing altitude in meters; implausible values (below 100 m
    or above 4,500 m) were set to \code{NA}}
  }
}
\details{
One lot with a recording error (total score near zero) was removed. Rows
represent distinct lots submitted for grading, not a random sample of world
coffee; interpret inference accordingly.
}
\source{
Coffee Quality Institute database, compiled by James LeDoux; via the
TidyTuesday archive (2020-07-07),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(total_score ~ process, data = coffee)
plot(total_score ~ altitude, data = coffee)
}
\keyword{datasets}

