\name{coasters}
\alias{coasters}
\docType{data}
\title{Roller Coasters of the World}
\description{
Roller coasters worldwide with design specifications and operating status,
from the Captain Coaster community database.
}
\usage{coasters}
\format{
  A data frame with 1,207 rows (one per coaster). Variables:
  \describe{
    \item{name}{Coaster name (character)}
    \item{park}{Amusement park where the coaster operates (character)}
    \item{material}{\code{Steel}, \code{Wooden}, or \code{Hybrid} (factor)}
    \item{seating}{Seating type; five most common kept, rest \code{Other} (factor)}
    \item{status}{\code{Operating}, \code{Closed}, or \code{Other} (factor)}
    \item{speed}{Top speed, km/h}
    \item{height}{Maximum height, meters}
    \item{length}{Track length, meters}
    \item{inversions}{Number of inversions (loops, corkscrews, etc.)}
  }
}
\details{
The source codes unknown speed, height, and length as 0; these were
recoded to \code{NA}, as were two heights of 902 m (data-entry errors; the
world's tallest coaster is 139 m), and coasters missing any of the three were
removed, which biases the
sample toward better-documented (often larger) coasters. Speed and height are
strongly related -- a natural regression example.
}
\source{
Captain Coaster community database, compiled by Matteo Caponi,
\url{https://github.com/MatteoCaponi/Roaller_Coaster_Project}. Data retrieved July 2026.
}
\examples{
plot(speed ~ height, data = coasters, col = as.integer(coasters$material))
}
\keyword{datasets}

