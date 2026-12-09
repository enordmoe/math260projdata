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
\section{Inference with population data}{
This dataset is not a random sample: it contains the films that have been rated on BechdelTest.com and have budget data. Its summary statistics describe this group exactly, and it is not clear what larger population the group represents.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.

The dataset has 3 quantitative variables, all measuring money, so plan questions that make good use of its categorical variables.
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

