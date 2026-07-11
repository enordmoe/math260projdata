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
\source{
Corlett, Stavnichuk, and Komarova (2020), \emph{Life Sciences in Space
Research}; via the TidyTuesday archive (2020-07-14),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(total_hours ~ background, data = astronauts)
}
\keyword{datasets}

