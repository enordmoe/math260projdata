\name{hawks}
\alias{hawks}
\docType{data}
\title{Hawks Captured at Lake MacBride, Iowa}
\description{
Hawks of three species captured and measured by students and faculty at Cornell College during fall migration near Lake MacBride, Iowa, 1992-2003.
}
\usage{hawks}
\format{
  A data frame with 893 rows (one per hawk). Variables:
  \describe{
    \item{year}{Year captured}
    \item{month}{Month captured (factor)}
    \item{species}{\code{Sharp-shinned}, Cooper's, or \code{Red-tailed} (factor)}
    \item{age}{\code{Immature} or \code{Adult} (factor)}
    \item{sex}{\code{Female} or \code{Male}; recorded mainly for Cooper's and sharp-shinned hawks (factor)}
    \item{wing}{Length of primary wing feather, mm}
    \item{weight}{Body weight, grams}
    \item{culmen}{Length of upper bill, mm}
    \item{hallux}{Length of the killing talon, mm}
    \item{tail}{Tail length, mm}
  }
}
\details{
Measurements impossible for the recorded species (more than 6 robust standard deviations from the species median) were treated as errors. Four birds with two or more such values, probably species-coding errors, were removed, and single values were set to \code{NA}. One talon of 341.4 mm (a misplaced decimal) was set to \code{NA}. Species differ greatly in size, so most analyses should be done within one species or compare species.
}
\section{Design}{
Birds caught as they passed through on fall migration, a natural sample from the migrating population. It is not a random sample, but there is little reason to think capture depends on body size within a species.
}
\section{Suggested questions}{
Are adult red-tailed hawks heavier than immature ones? Among sharp-shinned hawks, how much larger are females? How well does wing length predict weight?
}
\source{
Cornell College, Lake MacBride Raptor Project (data from Bob Black); via the \code{Stat2Data} R package (\code{Hawks}).
}
\examples{
boxplot(weight ~ species, data = hawks)
rt <- subset(hawks, species == "Red-tailed")
plot(weight ~ wing, data = rt)
}
\keyword{datasets}
