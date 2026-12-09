\name{wind_projects}
\alias{wind_projects}
\docType{data}
\title{US Wind Energy Projects}
\description{
Wind energy projects in the United States Wind Turbine Database (USGS and
Lawrence Berkeley National Laboratory), one row per project, with turbine
specifications and project scale.
}
\usage{wind_projects}
\format{
  A data frame with 1,223 rows (one per wind project). Variables:
  \describe{
    \item{project}{Project name (character)}
    \item{state}{Two-letter state abbreviation (factor)}
    \item{region}{Census region: \code{Northeast}, \code{Midwest},
      \code{South}, \code{West} (factor)}
    \item{manufacturer}{Turbine manufacturer; six most common kept, rest
      \code{Other} (factor)}
    \item{year}{Year the project became operational}
    \item{n_turbines}{Number of turbines in the project}
    \item{project_capacity}{Total project capacity, megawatts}
    \item{turbine_capacity}{Capacity of an individual turbine, kilowatts}
    \item{hub_height}{Turbine hub height, meters}
    \item{rotor_diameter}{Rotor diameter, meters}
  }
}
\details{
The source lists one row per turbine, but turbines within a project are
essentially identical, so the project is the independent unit; the database
was collapsed to one row per project. The source codes missing values as
-9999; these were recoded to \code{NA} and projects missing key
specifications were removed. Turbine specifications are left-skewed (a few
small, old turbines trail a modern majority) -- a contrast to the
right-skewed money and population variables elsewhere in this package.
Data retrieved July 2026.
}
\section{Inference with population data}{
This dataset contains a whole population (essentially every U.S. wind project), not a random sample from a larger one. Its summary statistics are the exact values for that population, so there is no sampling error to measure.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.
}
\source{
US Wind Turbine Database (USGS / LBNL), via the TidyTuesday archive
(2018-11-06), \url{https://github.com/rfordatascience/tidytuesday}.
}
\examples{
plot(project_capacity ~ n_turbines, data = wind_projects, log = "xy")
boxplot(hub_height ~ region, data = wind_projects)
}
\keyword{datasets}
