\name{tornadoes}
\alias{tornadoes}
\docType{data}
\title{U.S. Tornadoes, 2000-2022}
\description{
A random sample of 2,000 tornadoes recorded in the United States from 2000 to 2022 by the NOAA Storm Prediction Center, with strength, size, timing, and casualties.
}
\usage{tornadoes}
\format{
  A data frame with 2,000 rows (one per tornado). Variables:
  \describe{
    \item{year}{Year}
    \item{month}{Month (factor)}
    \item{season}{Season (factor)}
    \item{state}{State where the tornado began (character)}
    \item{region}{Census region (factor)}
    \item{time_of_day}{Began during the day (6am-6pm) or night, local time (factor)}
    \item{magnitude}{Strength on the (Enhanced) Fujita scale, 0-5}
    \item{ef_scale}{Strength category: \code{EF0} to \code{EF3+} (factor)}
    \item{length_miles}{Path length, miles}
    \item{width_yards}{Path width, yards}
    \item{injuries}{Number of injuries}
    \item{fatalities}{Number of deaths}
    \item{multi_state}{Track crossed state lines (factor)}
  }
}
\details{
The source lists tornadoes that cross state lines both as a whole and by state; only the whole-track record was kept, so each tornado appears once. Tornadoes of unknown strength were removed. Injuries and deaths are mostly 0.
}
\section{Design}{
A simple random sample from all recorded U.S. tornadoes in 2000-2022. Results generalize to tornadoes in this period.
}
\section{Suggested questions}{
Are nighttime tornadoes more often deadly? Are stronger tornadoes longer? Do tornadoes in the South differ from those in the Midwest?
}
\source{
NOAA Storm Prediction Center, \url{https://www.spc.noaa.gov/wcm/}; via the TidyTuesday archive (2023-05-16).
}
\examples{
boxplot(length_miles ~ ef_scale, data = tornadoes, log = "y")
table(tornadoes$time_of_day, tornadoes$fatalities > 0)
}
\keyword{datasets}
