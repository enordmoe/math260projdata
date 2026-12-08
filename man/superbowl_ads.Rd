\name{superbowl_ads}
\alias{superbowl_ads}
\docType{data}
\title{Super Bowl Commercials, 2000--2020}
\description{
233 Super Bowl commercials from ten major brands, hand-coded for content
characteristics, with YouTube engagement statistics.
}
\usage{superbowl_ads}
\format{
  A data frame with 228 rows (one per commercial). Variables:
  \describe{
    \item{brand}{Brand, 10 levels (factor)}
    \item{funny}{Contains humor: \code{Yes}/\code{No} (factor)}
    \item{patriotic}{Patriotic content: \code{Yes}/\code{No} (factor)}
    \item{celebrity}{Features a celebrity: \code{Yes}/\code{No} (factor)}
    \item{animals}{Features animals: \code{Yes}/\code{No} (factor)}
    \item{uses_danger}{Depicts danger: \code{Yes}/\code{No} (factor)}
    \item{year}{Year the ad aired}
    \item{views}{YouTube view count}
    \item{likes}{YouTube like count}
    \item{comments}{YouTube comment count}
  }
}
\details{
Ads with no available YouTube statistics and three duplicated records were
removed. View counts span
several orders of magnitude, and virality is driven by factors beyond content
coding -- a good setting for discussing lurking variables. This is the
smallest dataset in the package (n = 228).
}
\section{Use in projects}{
\strong{Descriptive use recommended.} It has only 3 quantitative variables, fewer than the project's recommended mix. For an inference-focused project, consider a dataset whose help page includes a \emph{Design} section describing a random sample or randomized experiment (see \code{?math260projdata}).
}
\source{
FiveThirtyEight and superbowl-ads.com, via the TidyTuesday archive
(2021-03-02), \url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(log10(views) ~ funny, data = superbowl_ads)
}
\keyword{datasets}

