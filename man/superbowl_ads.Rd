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
\section{Inference with population data}{
This dataset is not a random sample: it contains every commercial from ten major brands in these years. Its summary statistics describe this group exactly, and it is not clear what larger population the group represents.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.

The dataset has 3 quantitative variables, so plan questions that make good use of its categorical variables.
}
\source{
FiveThirtyEight and superbowl-ads.com, via the TidyTuesday archive
(2021-03-02), \url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(log10(views) ~ funny, data = superbowl_ads)
}
\keyword{datasets}

