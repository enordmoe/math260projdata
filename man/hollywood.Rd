\name{hollywood}
\alias{hollywood}
\docType{data}
\title{Hollywood Movie Budgets and Grosses}
\description{
Feature films released 1970--2018 with production budgets, box-office
grosses, genre, and MPAA rating.
}
\usage{hollywood}
\format{
  A data frame with 3,206 rows (one per film). Variables:
  \describe{
    \item{movie}{Film title (character)}
    \item{genre}{\code{Action}, \code{Adventure}, \code{Comedy}, \code{Drama},
    or \code{Horror} (factor)}
    \item{rating}{MPAA rating: \code{G}, \code{PG}, \code{PG-13}, \code{R} (factor)}
    \item{distributor}{Distributor; eight largest kept, rest \code{Other} (factor)}
    \item{year}{Year of release}
    \item{budget}{Production budget, millions of US dollars (not inflation-adjusted)}
    \item{domestic_gross}{US gross, millions of US dollars}
    \item{worldwide_gross}{Worldwide gross, millions of US dollars}
  }
}
\details{
Films with no MPAA rating, one duplicated record, and 29 films with a
worldwide gross of exactly zero (unreleased when the source was compiled)
were removed. A domestic gross of zero remains for films released only
internationally. Dollar figures are nominal, so
comparisons across decades mix inflation with real change; comparing within a
period or adding year to a model are good discussion points.
}
\section{Inference with population data}{
This dataset is not a random sample: it contains the films in the source database with budget and gross data. Its summary statistics describe this group exactly, and it is not clear what larger population the group represents.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.

The dataset has 3 quantitative variables, all measuring money, so plan questions that make good use of its categorical variables.
}
\source{
The-Numbers.com via the TidyTuesday archive (2018-10-23),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(log10(worldwide_gross) ~ genre, data = hollywood)
}
\keyword{datasets}

