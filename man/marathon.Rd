\name{marathon}
\alias{marathon}
\docType{data}
\title{Boston Marathon Finishers, 2014}
\description{
A random sample of 2,500 finishers of the 2014 Boston Marathon with times,
demographics, and residence.
}
\usage{marathon}
\format{
  A data frame with 2,500 rows (one per runner). Variables:
  \describe{
    \item{gender}{\code{Female} or \code{Male} (factor)}
    \item{country}{Country of residence, three-letter code (factor)}
    \item{age_group}{Age division: \code{18-34}, \code{35-44}, \code{45-54},
    \code{55-64}, \code{65+} (factor)}
    \item{age}{Age in years}
    \item{finish_time}{Official finish time in minutes}
    \item{half_split}{Time at the halfway point in minutes}
    \item{pace}{Pace in minutes per mile}
    \item{overall_place}{Overall finishing place}
  }
}
\details{
A simple random sample of 2,500 (seed 260) from 31,915 finishers. Boston is
a qualification-only race, so these runners are much faster than marathoners
in general -- a nice example of a selection effect. Comparing
\code{half_split * 2} with \code{finish_time} identifies runners who slowed
in the second half.
}
\source{
Boston Athletic Association results, archived by Bill Mill,
\url{https://github.com/llimllib/bostonmarathon}. Data retrieved July 2026.
}
\examples{
boxplot(finish_time ~ gender, data = marathon)
}
\keyword{datasets}

