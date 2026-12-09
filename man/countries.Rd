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
\section{Use in projects}{
\strong{Descriptive use recommended.} This dataset is a complete population (essentially every country in the world), not a sample. Summaries and graphs describe it exactly, so there is no sampling error for a confidence interval or test to measure. Use it for descriptive and regression posters; inference is meaningful only if you treat the data as a sample from a broader process, and you should explain that choice. For an inference-focused project, consider a dataset whose help page includes a \emph{Design} section describing a random sample or randomized experiment (see \code{?math260projdata}).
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

