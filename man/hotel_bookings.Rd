\name{hotel_bookings}
\alias{hotel_bookings}
\docType{data}
\title{Hotel Bookings in Portugal}
\description{
A random sample of 2,000 bookings at a city hotel in Lisbon and a resort hotel in the Algarve, for arrivals from July 2015 to August 2017, with stay details, price, and whether the booking was canceled.
}
\usage{hotel_bookings}
\format{
  A data frame with 2,000 rows (one per booking). Variables:
  \describe{
    \item{hotel}{\code{City Hotel} or \code{Resort Hotel} (factor)}
    \item{canceled}{Booking was canceled (factor)}
    \item{arrival_year}{Year of arrival}
    \item{arrival_month}{Month of arrival (factor)}
    \item{lead_time}{Days between booking and arrival}
    \item{weekend_nights}{Weekend nights booked}
    \item{week_nights}{Weeknights booked}
    \item{total_nights}{Total nights booked}
    \item{adults}{Number of adults}
    \item{children}{Children or babies included (factor)}
    \item{meal}{Meal plan (factor)}
    \item{market_segment}{How the booking was made (TA = travel agent) (factor)}
    \item{customer_type}{Type of booking (factor)}
    \item{deposit}{\code{No deposit} or \code{Deposit} (factor)}
    \item{repeat_guest}{Guest had stayed before (factor)}
    \item{daily_rate}{Average daily rate, euros}
    \item{special_requests}{Number of special requests}
    \item{booking_changes}{Number of changes to the booking}
  }
}
\details{
Bookings with no guests, a daily rate of 0 or below, or an implausible rate above 1,000 euros were removed, along with exact duplicate rows, before sampling.
}
\section{Design}{
A simple random sample from all bookings at these two hotels over the period. Results describe these hotels' bookings, and are best treated as a sample from their booking process.
}
\section{Suggested questions}{
Are bookings made far in advance more likely to be canceled? Is the resort more expensive than the city hotel? Do guests with special requests cancel less often?
}
\source{
Antonio, N., de Almeida, A., and Nunes, L. (2019). Hotel booking demand datasets. \emph{Data in Brief} 22, 41-49; via the TidyTuesday archive (2020-02-11).
}
\examples{
boxplot(lead_time ~ canceled, data = hotel_bookings)
boxplot(daily_rate ~ hotel, data = hotel_bookings)
}
\keyword{datasets}
