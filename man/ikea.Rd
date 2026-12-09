\name{ikea}
\alias{ikea}
\docType{data}
\title{IKEA Furniture Catalog}
\description{
Furniture items from the IKEA Saudi Arabia website (April 2020) with prices
and dimensions.
}
\usage{ikea}
\format{
  A data frame with 2,746 rows (one per product). Variables:
  \describe{
    \item{name}{Product name (character)}
    \item{category}{Furniture category, 17 levels (factor)}
    \item{online}{Sellable online: \code{Yes} or \code{No} (factor)}
    \item{other_colors}{Available in other colors: \code{Yes} or \code{No} (factor)}
    \item{price}{Price in US dollars (converted from Saudi riyals at 0.27 USD/SAR)}
    \item{depth}{Depth in cm (\code{NA} if not listed)}
    \item{height}{Height in cm (\code{NA} if not listed)}
    \item{width}{Width in cm (\code{NA} if not listed)}
  }
}
\details{
Duplicate item IDs (the same product listed under several categories) were
removed, keeping the first listing, and color variants with fully identical
specifications were collapsed to a single row. Prices were scraped in Saudi riyals and
converted at a fixed rate of 0.27 USD per SAR.
}
\section{Inference with population data}{
This dataset contains a whole population (the full IKEA Saudi Arabia furniture catalog), not a random sample from a larger one. Its summary statistics are the exact values for that population, so there is no sampling error to measure.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.
}
\source{
IKEA website via Kaggle (h. alrashidi), TidyTuesday archive (2020-11-03),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(log(price) ~ other_colors, data = ikea)
}
\keyword{datasets}

