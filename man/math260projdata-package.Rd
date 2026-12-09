\name{math260projdata-package}
\alias{math260projdata-package}
\alias{math260projdata}
\docType{package}
\title{Datasets for Applied Statistics Poster Projects}
\description{
Forty-three datasets prepared for introductory applied statistics group
projects. Every dataset has at least three categorical and three quantitative
variables, at least 100 cases, and one clearly defined unit per row. Data come
from public online sources and were cleaned and restructured for classroom
use; each help page documents the variables, the source, and every cleaning
step.
}
\details{
\strong{Samples, experiments, and processes.} These come from random samples,
randomized experiments, or ongoing processes, so both confidence intervals
and hypothesis tests have a clear meaning. Each help page has a \emph{Design} section
explaining how the data were collected and what conclusions they support.

\emph{Random samples} (results generalize to a population):
\tabular{ll}{
  \code{gss2024} \tab General Social Survey 2024 (U.S. adult) \cr
  \code{pisa_usa} \tab PISA 2022 test scores (U.S. 15-year-old) \cr
  \code{yrbs} \tab Youth Risk Behavior Survey 2013 (high school student) \cr
  \code{acs2012} \tab American Community Survey 2012 (U.S. adult) \cr
  \code{births2014} \tab U.S. births 2014 (birth) \cr
  \code{nyc_flights} \tab NYC departures 2023 (flight) \cr
  \code{hotel_bookings} \tab Portuguese hotel bookings (booking) \cr
  \code{lending_club} \tab peer-to-peer personal loans (loan) \cr
  \code{tornadoes} \tab U.S. tornadoes 2000-2022 (tornado) \cr
  \code{chess_games} \tab online chess games (game) \cr
  \code{pumpkins} \tab giant pumpkin weigh-offs (pumpkin) \cr
  \code{marathon} \tab Boston Marathon 2014 finishers (runner) \cr
  \code{spotify_songs} \tab Spotify audio features (song) \cr
  \code{board_games} \tab BoardGameGeek ratings (game) \cr
  \code{video_games} \tab video game sales by region (game) \cr
  \code{meteorites} \tab NASA meteorite landings (meteorite) \cr
  \code{olympians} \tab Olympic athletes 1960-2016 (athlete) \cr
}
\emph{Randomized experiments} (support cause-and-effect conclusions):
\tabular{ll}{
  \code{job_training} \tab National Supported Work job training (participant) \cr
  \code{class_size} \tab Project STAR small classes (student) \cr
  \code{licorice_trial} \tab licorice gargle and sore throat (patient) \cr
  \code{help_trial} \tab HELP clinic for adults in detox (patient) \cr
  \code{word_club} \tab Big Word Club vocabulary program (student) \cr
}
\emph{Ongoing processes} (a full season or period, treated as a sample from the process):
\tabular{ll}{
  \code{field_goals} \tab NFL field goal attempts 2024 (attempt) \cr
  \code{mlb_games} \tab MLB games 2025 (game) \cr
  \code{himalaya} \tab Himalayan expeditions 2020-2024 (expedition) \cr
  \code{hawks} \tab hawks on fall migration in Iowa (hawk) \cr
  \code{coffee} \tab professional coffee grading (coffee lot) \cr
  \code{coasters} \tab roller coaster specs (coaster) \cr
}

\strong{Complete populations and collections.} These contain a whole
population or a complete list rather than a random sample, so their
summaries are exact and there is no sampling error. Inference still works if
you ask whether an observed difference or relationship could be explained by
chance alone, which is what a randomization test checks. Confidence intervals
are harder to interpret here. Each help page explains this under
\emph{Inference with population data}.
\tabular{ll}{
  \code{astronauts} \tab astronauts of the world (person) \cr
  \code{bechdel} \tab Bechdel test and movie finances (film) \cr
  \code{billionaires} \tab 2014 Forbes billionaires (person) \cr
  \code{colleges} \tab US college costs and salaries (institution) \cr
  \code{counties} \tab US county demographics (county) \cr
  \code{countries} \tab development and emissions (country) \cr
  \code{happiness} \tab World Happiness Report 2023 (country) \cr
  \code{hollywood} \tab movie budgets and grosses (film) \cr
  \code{house_2022} \tab 2022 US House results (district) \cr
  \code{ikea} \tab IKEA furniture catalog (product) \cr
  \code{nobel} \tab Nobel laureates 1901-2016 (award) \cr
  \code{starbucks} \tab Starbucks drink nutrition (menu item) \cr
  \code{superbowl_ads} \tab Super Bowl commercials (ad) \cr
  \code{volcanoes} \tab Smithsonian volcano database (volcano) \cr
  \code{wind_projects} \tab US wind energy projects (project) \cr
}
Type \code{?gss2024} (or any dataset name) for full documentation.
Random samples were drawn with seed 260 for reproducibility.
}
\keyword{package}
