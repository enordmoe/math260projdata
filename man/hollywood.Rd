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
\section{Use in projects}{
\strong{Descriptive use recommended.} It has only 3 quantitative variables, all measuring money, fewer than the project's recommended mix. For an inference-focused project, consider a dataset whose help page includes a \emph{Design} section describing a random sample or randomized experiment (see \code{?math260projdata}).
}
\source{
The-Numbers.com via the TidyTuesday archive (2018-10-23),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(log10(worldwide_gross) ~ genre, data = hollywood)
}
\keyword{datasets}

