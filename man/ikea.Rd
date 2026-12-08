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
\section{Use in projects}{
\strong{Descriptive use recommended.} This dataset is a complete population (the full IKEA Saudi Arabia furniture catalog), not a sample. Summaries and graphs describe it exactly, so there is no sampling error for a confidence interval or test to measure. Use it for descriptive and regression posters; inference is meaningful only if you treat the data as a sample from a broader process, and you should explain that choice. For an inference-focused project, consider a dataset whose help page includes a \emph{Design} section describing a random sample or randomized experiment (see \code{?math260projdata}).
}
\source{
IKEA website via Kaggle (h. alrashidi), TidyTuesday archive (2020-11-03),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(log(price) ~ other_colors, data = ikea)
}
\keyword{datasets}

