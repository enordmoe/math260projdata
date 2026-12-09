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
\section{Inference with population data}{
This dataset contains a whole population (essentially every known Holocene volcano), not a random sample from a larger one. Its summary statistics are the exact values for that population, so there is no sampling error to measure.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.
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
