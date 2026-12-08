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
\section{Use in projects}{
\strong{Descriptive use recommended.} This dataset is a complete population (all 435 U.S. House districts), not a sample. Summaries and graphs describe it exactly, so there is no sampling error for a confidence interval or test to measure. Use it for descriptive and regression posters; inference is meaningful only if you treat the data as a sample from a broader process, and you should explain that choice. For an inference-focused project, consider a dataset whose help page includes a \emph{Design} section describing a random sample or randomized experiment (see \code{?math260projdata}).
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
