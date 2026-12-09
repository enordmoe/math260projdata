\name{countries}
\alias{countries}
\docType{data}
\title{Country Development and Emissions Indicators}
\description{
One row per country (2018) with population, GDP per capita, carbon dioxide
emissions, and energy use, plus UN region classifications.
}
\usage{countries}
\format{
  A data frame with 164 rows (one per country). Variables:
  \describe{
    \item{country}{Country name (character)}
    \item{region}{UN region: \code{Africa}, \code{Americas}, \code{Asia},
    \code{Europe}, \code{Oceania} (factor)}
    \item{sub_region}{UN sub-region, 17 levels (factor)}
    \item{income_group}{Income class derived from GDP per capita: \code{Low}
    (under $5,000), \code{Middle} ($5,000--$20,000), \code{High}
    (over $20,000) (factor)}
    \item{population}{Population in millions}
    \item{gdp_per_capita}{GDP per capita, international-2011 dollars}
    \item{co2_per_capita}{CO2 emissions, tonnes per person per year}
    \item{energy_per_capita}{Primary energy consumption, kWh per person per year}
  }
}
\details{
Data are for 2018, the most recent year with complete GDP coverage in the
source. Aggregates (world, continents) and countries missing GDP or CO2 were
removed. \code{income_group} is a coarse teaching classification derived
from \code{gdp_per_capita}, not the official World Bank one, so avoid using
the two variables as if independent. Taiwan has no UN region assignment in
the source and was coded Asia / Eastern Asia.
}
\section{Inference with population data}{
This dataset contains a whole population (essentially every country in the world), not a random sample from a larger one. Its summary statistics are the exact values for that population, so there is no sampling error to measure.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.
}
\source{
Our World in Data CO2 and Greenhouse Gas Emissions dataset
(\url{https://github.com/owid/co2-data}), merged with UN region codes from
\url{https://github.com/lukes/ISO-3166-Countries-with-Regional-Codes}. Data retrieved July 2026.
}
\examples{
plot(co2_per_capita ~ gdp_per_capita, data = countries, log = "xy")
}
\keyword{datasets}

