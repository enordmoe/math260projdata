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
\section{Use in projects}{
\strong{Descriptive use recommended.} This dataset is a complete population (every drink on the Starbucks menu), not a sample. Summaries and graphs describe it exactly, so there is no sampling error for a confidence interval or test to measure. Use it for descriptive and regression posters; inference is meaningful only if you treat the data as a sample from a broader process, and you should explain that choice. For an inference-focused project, consider a dataset whose help page includes a \emph{Design} section describing a random sample or randomized experiment (see \code{?math260projdata}).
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

