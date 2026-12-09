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
\section{Inference with population data}{
This dataset contains a whole population (everyone on the 2014 Forbes billionaires list), not a random sample from a larger one. Its summary statistics are the exact values for that population, so there is no sampling error to measure.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.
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

