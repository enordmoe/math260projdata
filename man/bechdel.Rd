\name{bechdel}
\alias{bechdel}
\docType{data}
\title{Bechdel Test Results and Movie Finances}
\description{
Films from 1970--2013 with their result on the Bechdel test (does the movie
feature two named women who talk to each other about something other than a
man?) together with inflation-adjusted budget and box-office figures.
}
\usage{bechdel}
\format{
  A data frame with 1,776 rows (one per film). Variables:
  \describe{
    \item{title}{Film title (character)}
    \item{year}{Year of release}
    \item{result}{Bechdel test result: \code{Pass} or \code{Fail} (factor)}
    \item{test_detail}{Detailed test outcome: \code{ok} (passes), \code{dubious},
    \code{men} (women only talk about men), \code{notalk} (women don't talk
    to each other), \code{nowomen} (fewer than two named women) (factor)}
    \item{decade}{Decade of release, e.g. \code{1990s} (factor)}
    \item{budget}{Production budget, millions of 2013 US dollars}
    \item{domestic_gross}{US box-office gross, millions of 2013 US dollars}
    \item{intl_gross}{Worldwide box-office gross, millions of 2013 US dollars}
  }
}
\details{
Films with missing box-office information were removed. Dollar figures are
inflation-adjusted to 2013 by the original source. A natural question: do
films that pass the test earn less, or are they simply given smaller budgets?
}
\section{Use in projects}{
\strong{Descriptive use recommended.} It has only 3 quantitative variables, all measuring money, fewer than the project's recommended mix. For an inference-focused project, consider a dataset whose help page includes a \emph{Design} section describing a random sample or randomized experiment (see \code{?math260projdata}).
}
\source{
FiveThirtyEight, \emph{The Dollar-And-Cents Case Against Hollywood's Exclusion
of Women} (data from BechdelTest.com and The-Numbers.com),
\url{https://github.com/fivethirtyeight/data/tree/master/bechdel}. Data retrieved July 2026.
}
\examples{
summary(bechdel$result)
boxplot(budget ~ result, data = bechdel)
}
\keyword{datasets}

