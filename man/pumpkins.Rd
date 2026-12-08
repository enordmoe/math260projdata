\name{pumpkins}
\alias{pumpkins}
\docType{data}
\title{Giant Pumpkin Weigh-Offs, 2013-2021}
\description{
A random sample of 2,000 giant pumpkins entered in Great Pumpkin Commonwealth weigh-off competitions from 2013 to 2021, with measured weight, the over-the-top size measurement, and the weight estimated from it.
}
\usage{pumpkins}
\format{
  A data frame with 2,000 rows (one per pumpkin entry). Variables:
  \describe{
    \item{year}{Competition year}
    \item{country}{\code{United States}, \code{Canada}, \code{Europe}, \code{Other} (factor)}
    \item{state}{Grower's state or province (character)}
    \item{site}{Weigh-off site (character)}
    \item{weight_lbs}{Official weight, pounds}
    \item{ott}{Over-the-top measurement (circumference plus two arcs), inches}
    \item{est_weight}{Weight estimated from \code{ott} using the official chart, pounds}
    \item{pct_vs_chart}{Percent by which actual weight exceeded the chart estimate}
    \item{pollination}{How the pumpkin was pollinated: \code{Open}, \code{Self}, or \code{Hand cross} (factor)}
    \item{vs_chart}{\code{Heavy} or \code{Light} compared with the chart estimate (factor)}
    \item{place}{Place in that year's worldwide ranking}
  }
}
\details{
Only giant pumpkins were kept (not squash, tomatoes, or other vegetables in the source). Over-the-top measurements of 0 (not taken), of more than 550 inches (physically implausible), or with chart estimates off by more than 50 percent (measurement or entry errors) were set to \code{NA}. The heaviest pumpkin, 2,702.9 lb (Italy, 2021), was then the world record. \code{pollination} is missing when the grower did not report it.
}
\section{Design}{
A simple random sample of competition entries, which can be treated as a sample from the process of giant-pumpkin growing. Many growers enter more than one pumpkin.
}
\section{Suggested questions}{
How accurately does the over-the-top measurement predict weight? Are self-pollinated pumpkins lighter than hand-crossed ones? Have giant pumpkins gotten heavier over time?
}
\source{
Great Pumpkin Commonwealth, \url{https://www.bigpumpkins.com}; via the TidyTuesday archive (2021-10-19).
}
\examples{
plot(weight_lbs ~ ott, data = pumpkins, cex = 0.4)
boxplot(weight_lbs ~ pollination, data = pumpkins)
}
\keyword{datasets}
