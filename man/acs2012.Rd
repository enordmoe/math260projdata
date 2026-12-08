\name{acs2012}
\alias{acs2012}
\docType{data}
\title{American Community Survey, 2012 (Adults)}
\description{
Adults (18 and older) from a random sample of 2,000 people in the 2012 American Community Survey, the Census Bureau's annual survey, with income, work hours, commute time, and demographics.
}
\usage{acs2012}
\format{
  A data frame with 1,561 rows (one per person). Variables:
  \describe{
    \item{age}{Age in years}
    \item{gender}{\code{Female} or \code{Male} (factor)}
    \item{race}{\code{White}, \code{Black}, \code{Asian}, \code{Other} (factor)}
    \item{citizen}{U.S. citizen (factor)}
    \item{language}{Language spoken at home: \code{English} or \code{Other} (factor)}
    \item{married}{Currently married (factor)}
    \item{education}{\code{High school or lower}, \code{College}, \code{Graduate} (factor)}
    \item{disability}{Has a disability (factor)}
    \item{employment}{\code{Employed}, \code{Unemployed}, \code{Not in labor force} (factor)}
    \item{income}{Annual income, dollars (0 for people with no income)}
    \item{hours_worked}{Usual hours worked per week; \code{NA} if not working}
    \item{commute_min}{Travel time to work, minutes; \code{NA} if not commuting}
  }
}
\details{
People under 18 were removed because they have no income or work data. Income is very right-skewed and includes many zeros (people not working); consider analyzing employed people only, or a log scale.
}
\section{Design}{
The ACS is a probability sample of U.S. households; the 2,000 people were randomly selected from the 2012 public-use file. Results generalize to U.S. adults in 2012.
}
\section{Suggested questions}{
Among employed adults, do men and women differ in income? Do people with a disability have lower employment rates? Are longer work hours associated with higher income?
}
\source{
U.S. Census Bureau, American Community Survey 2012; via the \code{openintro} R package (\code{acs12}).
}
\examples{
emp <- subset(acs2012, employment == "Employed")
boxplot(income ~ gender, data = emp)
}
\keyword{datasets}
