\name{nyc_flights}
\alias{nyc_flights}
\docType{data}
\title{Flights Departing New York City, 2023}
\description{
A random sample of 2,000 flights that departed the three New York City airports in 2023, joined with airport weather at departure and aircraft information.
}
\usage{nyc_flights}
\format{
  A data frame with 2,000 rows (one per flight). Variables:
  \describe{
    \item{month}{Month (factor)}
    \item{season}{Season (factor)}
    \item{origin}{Departure airport: \code{EWR}, \code{JFK}, \code{LGA} (factor)}
    \item{carrier}{Airline code; eight largest kept, rest \code{Other} (factor)}
    \item{dest}{Destination airport code (character)}
    \item{dep_hour}{Scheduled departure hour (24-hour clock)}
    \item{distance}{Flight distance, miles}
    \item{air_time}{Time in the air, minutes}
    \item{dep_delay}{Departure delay, minutes (negative means early)}
    \item{arr_delay}{Arrival delay, minutes (negative means early)}
    \item{late_15}{Arrived 15 or more minutes late (factor)}
    \item{temp}{Temperature at departure, degrees F}
    \item{wind_speed}{Wind speed, mph}
    \item{precip}{Precipitation, inches}
    \item{visib}{Visibility, miles}
    \item{plane_year}{Year the aircraft was built}
    \item{seats}{Seats on the aircraft}
  }
}
\details{
Canceled and diverted flights (no delay recorded) were excluded before sampling. Delays are strongly right-skewed.
}
\section{Design}{
A simple random sample of departed flights from all 2023 NYC departures. Results generalize to 2023 departures from these airports.
}
\section{Suggested questions}{
Are flights in summer more often late than in winter? Do delays differ by airport? How well does departure delay predict arrival delay?
}
\source{
U.S. Bureau of Transportation Statistics, via the \code{nycflights23} R package.
}
\examples{
table(nyc_flights$origin, nyc_flights$late_15)
plot(arr_delay ~ dep_delay, data = nyc_flights, cex = 0.4)
}
\keyword{datasets}
