\name{starbucks}
\alias{starbucks}
\docType{data}
\title{Starbucks Drink Nutrition}
\description{
Nutrition facts for every drink and customization combination on the
official Starbucks menu (2021).
}
\usage{starbucks}
\format{
  A data frame with 1,147 rows (one per drink-size-milk-whip combination). Variables:
  \describe{
    \item{drink}{Drink name (character)}
    \item{size}{Serving size: \code{short}, \code{tall}, \code{grande},
    \code{venti}, and others (factor)}
    \item{milk}{Milk type: \code{None}, \code{Nonfat}, \code{2\%}, \code{Soy},
    \code{Coconut}, \code{Whole} (factor)}
    \item{whip}{Whipped cream: \code{Yes} or \code{No} (factor)}
    \item{calories}{Calories per serving}
    \item{sugar}{Sugar in grams}
    \item{total_fat}{Total fat in grams}
    \item{sodium}{Sodium in milligrams}
    \item{caffeine}{Caffeine in milligrams}
  }
}
\details{
Each row is a distinct menu configuration, so the same base drink appears in
several sizes and milk choices; treat rows as menu items, not independent
random draws, and consider filtering to one size for some analyses.
}
\source{
Official Starbucks nutrition information, compiled by PythonCoderUnicorn;
TidyTuesday archive (2021-12-21),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(calories ~ milk, data = starbucks)
}
\keyword{datasets}

