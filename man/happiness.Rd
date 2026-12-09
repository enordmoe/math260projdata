\name{happiness}
\alias{happiness}
\docType{data}
\title{World Happiness Report 2023}
\description{
Country-level happiness scores from the 2023 World Happiness Report (Gallup
World Poll) with the main explanatory indicators.
}
\usage{happiness}
\format{
  A data frame with 137 rows (one per country). Variables:
  \describe{
    \item{country}{Country name (character)}
    \item{whr_region}{World Happiness Report region, 10 levels (factor)}
    \item{continent}{UN region: \code{Africa}, \code{Americas}, \code{Asia},
    \code{Europe}, \code{Oceania} (factor)}
    \item{sub_region}{UN sub-region (factor)}
    \item{happiness}{National average response (0--10) to the Cantril ladder
    life-evaluation question}
    \item{log_gdp}{Log GDP per capita}
    \item{social_support}{Share with someone to count on in times of trouble (0--1)}
    \item{life_expectancy}{Healthy life expectancy at birth, years}
    \item{freedom}{Satisfaction with freedom to make life choices (0--1)}
    \item{generosity}{Generosity measure (residual of donations on GDP)}
  }
}
\details{
Scores are national averages from probability-based Gallup World Poll
samples, 2020--2022 waves. UN region variables were merged in by ISO code;
they are \code{NA} for Kosovo, which lacks an ISO code; Taiwan, unassigned
in the UN source, was coded Asia / Eastern Asia.
}
\section{Inference with population data}{
This dataset contains a whole population (essentially every country surveyed in the World Happiness Report), not a random sample from a larger one. Its summary statistics are the exact values for that population, so there is no sampling error to measure.

Inference still makes sense if you ask a slightly different question: \emph{could the difference or relationship we see be explained by chance alone?} A hypothesis test answers that by comparing the observed result with what we would expect if the group labels were assigned at random, which is exactly what a randomization test in StatKey simulates (\code{t.test()} and \code{prop.test()} give similar answers). A small p-value says the pattern is too large to be a coincidence; it does not say the pattern holds in some larger population.

Confidence intervals are harder to interpret, because there is no larger population whose parameter they could capture. If you report one, explain what you are treating as the underlying process that produced these data, or rely on the hypothesis test and the descriptive statistics instead.
}
\source{
World Happiness Report 2023 (Helliwell et al., Sustainable Development
Solutions Network), \url{https://worldhappiness.report}; regions from
\url{https://github.com/lukes/ISO-3166-Countries-with-Regional-Codes}. Data retrieved July 2026.
}
\examples{
plot(happiness ~ log_gdp, data = happiness)
}
\keyword{datasets}

