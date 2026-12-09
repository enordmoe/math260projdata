\name{house_2022}
\alias{house_2022}
\docType{data}
\title{US House of Representatives Election Results, 2022}
\description{
The 2022 general election result for all 435 US House districts: winner's
party, vote share, and margin of victory.
}
\usage{house_2022}
\format{
  A data frame with 435 rows (one per congressional district). Variables:
  \describe{
    \item{state}{State (factor)}
    \item{district}{District number within state; 0 = at-large (character)}
    \item{region}{Census region: \code{Northeast}, \code{Midwest},
      \code{South}, \code{West} (factor)}
    \item{winner_party}{\code{Democrat} or \code{Republican} (factor)}
    \item{contested}{More than one candidate on the ballot:
      \code{Yes}/\code{No} (factor)}
    \item{total_votes}{Total votes cast in the district}
    \item{winner_share}{Winner's percent of the total vote}
    \item{margin}{Winner's margin over the runner-up, in percentage points}
    \item{n_candidates}{Number of named candidates}
  }
}
\details{
Built from candidate-level returns. In fusion-voting states (notably New
York), one candidate appears on several party lines; votes were summed per
candidate before determining winners, and the candidate's party is the line
that received the most votes. Write-in, blank, and scattering lines were
excluded from candidate counts but remain in \code{total_votes}. The 435
districts are the entire population of seats, so a confidence interval has no
larger group to generalize to; randomization tests of association are the
natural inference here. \code{winner_share} exceeds 99 in uncontested races.
Data retrieved July 2026.
}
\section{Inference with population data}{
This dataset contains a whole population (all 435 U.S. House districts), not a random sample from a larger one. Its summary statistics are the exact values for that population, so there is no sampling error to measure.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.
}
\source{
MIT Election Data + Science Lab, U.S. House 1976--2022, via the TidyTuesday
archive (2023-11-07), \url{https://github.com/rfordatascience/tidytuesday}.
}
\examples{
boxplot(margin ~ winner_party, data = house_2022)
table(house_2022$region, house_2022$winner_party)
}
\keyword{datasets}
