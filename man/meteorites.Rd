\name{meteorites}
\alias{meteorites}
\docType{data}
\title{Meteorite Landings Recorded by NASA}
\description{
A random sample of 1,500 meteorites that landed on Earth between 1800 and
2013, from NASA's Meteoritical Society database.
}
\usage{meteorites}
\format{
  A data frame with 1,500 rows (one per meteorite). Variables:
  \describe{
    \item{name}{Meteorite name (character)}
    \item{class}{Simplified classification: \code{H chondrite}, \code{L chondrite},
    \code{LL chondrite}, \code{Carbonaceous}, \code{Iron},
    \code{Achondrite}, \code{Other} (factor)}
    \item{fall}{\code{Fell} (observed falling) or \code{Found} (factor)}
    \item{hemisphere}{\code{Northern} or \code{Southern}, from latitude (factor)}
    \item{mass}{Mass in grams}
    \item{year}{Year of fall or find}
    \item{latitude}{Latitude of landing site}
    \item{longitude}{Longitude of landing site}
  }
}
\details{
Records with missing or zero mass, missing coordinates, coordinates of
exactly (0, 0), or years outside 1800--2013 were removed before sampling
1,500 rows (seed 260). The detailed Meteoritical Society classes were
collapsed into seven broad groups. Mass is extremely right-skewed; a log
transformation is natural.
}
\section{Use in projects}{
\strong{Descriptive use recommended.} It has only 3 quantitative variables, fewer than the project's recommended mix. For an inference-focused project, consider a dataset whose help page includes a \emph{Design} section describing a random sample or randomized experiment (see \code{?math260projdata}).
}
\source{
NASA Open Data Portal (Meteoritical Society), via the TidyTuesday archive
(2019-06-11), \url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
hist(log10(meteorites$mass))
}
\keyword{datasets}

