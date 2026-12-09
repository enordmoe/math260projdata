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
\section{Inference with population data}{
This dataset contains a whole population (every drink on the Starbucks menu), not a random sample from a larger one. Its summary statistics are the exact values for that population, so there is no sampling error to measure.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.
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

