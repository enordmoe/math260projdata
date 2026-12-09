\name{volcanoes}
\alias{volcanoes}
\docType{data}
\title{Volcanoes of the World}
\description{
Every Holocene volcano in the Smithsonian Global Volcanism Program database,
with type, tectonic setting, last known eruption, and nearby population.
}
\usage{volcanoes}
\format{
  A data frame with 958 rows (one per volcano). Variables:
  \describe{
    \item{volcano}{Volcano name (character)}
    \item{country}{Country (factor)}
    \item{region}{GVP region, 19 levels (factor)}
    \item{type}{Volcano type; six most common kept, rest \code{Other} (factor)}
    \item{tectonic_setting}{\code{Subduction zone}, \code{Rift zone}, or
      \code{Intraplate}; \code{NA} where unknown (factor)}
    \item{evidence}{Evidence category for Holocene activity, 5 levels (factor)}
    \item{primary_rock}{Dominant rock type (factor)}
    \item{elevation}{Summit elevation in meters (negative = submarine)}
    \item{last_eruption}{Year of most recent known eruption (negative = BCE);
      \code{NA} where unknown}
    \item{latitude}{Latitude}
    \item{longitude}{Longitude}
    \item{pop_10km}{Population living within 10 km}
    \item{pop_30km}{Population living within 30 km}
  }
}
\details{
In the source, the last-eruption year is a text column with \code{"Unknown"}
mixed among years -- a variable that looks quantitative but arrives as
categorical. It was converted to numeric with \code{Unknown} recoded to
\code{NA} (301 volcanoes). Type labels were normalized (e.g.,
"Stratovolcano(es)" to "Stratovolcano"). Nearby-population counts are
extremely right-skewed. This is a census of known Holocene volcanoes, not a
sample; randomization tests assess association strength rather than
generalization. Data retrieved July 2026.
}
\section{Use in projects}{
\strong{Descriptive use recommended.} This dataset is a complete population (essentially every known Holocene volcano), not a sample. Summaries and graphs describe it exactly, so there is no sampling error for a confidence interval or test to measure. Use it for descriptive and regression posters; inference is meaningful only if you treat the data as a sample from a broader process, and you should explain that choice. For an inference-focused project, consider a dataset whose help page includes a \emph{Design} section describing a random sample or randomized experiment (see \code{?math260projdata}).
}
\source{
Smithsonian Institution Global Volcanism Program, via the TidyTuesday archive
(2020-05-12), \url{https://github.com/rfordatascience/tidytuesday}.
}
\examples{
boxplot(elevation ~ tectonic_setting, data = volcanoes)
hist(log10(volcanoes$pop_30km + 1))
}
\keyword{datasets}
