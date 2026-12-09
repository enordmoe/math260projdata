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
\section{Inference with population data}{
This dataset contains a whole population (essentially every astronaut through 2019), not a random sample from a larger one. Its summary statistics are the exact values for that population, so there is no sampling error to measure.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.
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

