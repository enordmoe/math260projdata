\name{astronauts}
\alias{astronauts}
\docType{data}
\title{Astronauts of the World, 1961--2019}
\description{
Every person who flew to space through mid-2019, one row per astronaut, with
demographic information and career mission totals.
}
\usage{astronauts}
\format{
  A data frame with 564 rows (one per astronaut). Variables:
  \describe{
    \item{name}{Astronaut name (character)}
    \item{sex}{\code{male} or \code{female} (factor)}
    \item{nationality}{Nationality; six most common kept, rest \code{Other} (factor)}
    \item{background}{\code{military} or \code{civilian} at selection (factor)}
    \item{birth_year}{Year of birth}
    \item{selection_year}{Year selected into a space program}
    \item{missions}{Career number of missions flown}
    \item{total_hours}{Career total hours in space}
    \item{eva_hours}{Career total spacewalk (EVA) hours}
  }
}
\details{
The source lists one row per astronaut-mission; rows were collapsed to one
per astronaut by summing mission hours and EVA hours and keeping
selection-level fields from the first record. Career totals are as of
July 2019.
}
\section{Use in projects}{
\strong{Descriptive use recommended.} This dataset is a complete population (essentially every astronaut through 2019), not a sample. Summaries and graphs describe it exactly, so there is no sampling error for a confidence interval or test to measure. Use it for descriptive and regression posters; inference is meaningful only if you treat the data as a sample from a broader process, and you should explain that choice. For an inference-focused project, consider a dataset whose help page includes a \emph{Design} section describing a random sample or randomized experiment (see \code{?math260projdata}).
}
\source{
Corlett, Stavnichuk, and Komarova (2020), \emph{Life Sciences in Space
Research}; via the TidyTuesday archive (2020-07-14),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(total_hours ~ background, data = astronauts)
}
\keyword{datasets}

