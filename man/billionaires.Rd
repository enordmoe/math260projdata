\name{billionaires}
\alias{billionaires}
\docType{data}
\title{The World's Billionaires, 2014}
\description{
Everyone on the 2014 Forbes World's Billionaires list, enriched by Peterson
Institute researchers with how the fortune was made.
}
\usage{billionaires}
\format{
  A data frame with 1,653 rows (one per billionaire). Variables:
  \describe{
    \item{name}{Name (character)}
    \item{gender}{\code{male} or \code{female}; \code{NA} for some family
    entries (factor)}
    \item{region}{World region of citizenship (factor)}
    \item{industry}{Industry the fortune came from, 16 levels (factor)}
    \item{wealth_source}{\code{Self-made} or \code{Inherited} (factor)}
    \item{net_worth}{Net worth in billions of US dollars}
    \item{age}{Age in 2014; \code{NA} where unknown}
    \item{company_founded}{Year the associated company was founded (\code{NA} if
    unknown)}
    \item{rank}{Rank on the 2014 Forbes list (1 = wealthiest)}
  }
}
\details{
The source covers the 1996, 2001, and 2014 lists; only 2014 was kept so each
person appears once. Ages and founding years recorded as 0 or -1 were set to
\code{NA}. Net worth is severely right-skewed.
}
\source{
Forbes World's Billionaires with Peterson Institute for International
Economics additions, via the CORGIS Datasets Project
(\url{https://corgis-edu.github.io/corgis/csv/billionaires/}). Data retrieved July 2026.
}
\examples{
table(billionaires$wealth_source, billionaires$region)
}
\keyword{datasets}

