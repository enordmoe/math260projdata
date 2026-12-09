\name{olympians}
\alias{olympians}
\docType{data}
\title{Olympic Athletes, 1960--2016}
\description{
A random sample of 2,500 Olympic athletes (one row per athlete) with
physical characteristics, sport, and medal result.
}
\usage{olympians}
\format{
  A data frame with 2,500 rows (one per athlete). Variables:
  \describe{
    \item{name}{Athlete name (character)}
    \item{sex}{\code{M} or \code{F} (factor)}
    \item{season}{\code{Summer} or \code{Winter} (factor)}
    \item{sport}{Sport contested (factor)}
    \item{medal}{\code{Gold}, \code{Silver}, \code{Bronze}, or \code{None} in the
    sampled event (factor)}
    \item{age}{Age in years at the games}
    \item{height}{Height in cm}
    \item{weight}{Weight in kg}
    \item{year}{Year of the games}
    \item{country}{Team name (character)}
  }
}
\details{
The source lists one row per athlete-event; to avoid repeated measures, one
row (the athlete's first listed event) was kept per athlete before drawing a
simple random sample of 2,500 (seed 260). Games before 1960 and rows with
missing age, height, or weight were excluded.
}
\section{Use in projects}{
\strong{Descriptive use recommended.} It has only 3 quantitative variables, fewer than the project's recommended mix. For an inference-focused project, consider a dataset whose help page includes a \emph{Design} section describing a random sample or randomized experiment (see \code{?math260projdata}).
}
\source{
Kaggle 120 Years of Olympic History (rgriffin, scraped from
sports-reference.com), via the TidyTuesday archive (2024-08-06),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(height ~ sex, data = olympians)
}
\keyword{datasets}

