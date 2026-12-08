\name{field_goals}
\alias{field_goals}
\docType{data}
\title{NFL Field Goal Attempts, 2024 Season}
\description{
Every field goal attempt in the 2024 NFL season, including the playoffs, with kick distance, outcome, stadium conditions, and game situation.
}
\usage{field_goals}
\format{
  A data frame with 1,166 rows (one per field goal attempt). Variables:
  \describe{
    \item{week}{Week of the season (19-22 are playoffs)}
    \item{season_type}{\code{Regular} or \code{Playoffs} (factor)}
    \item{team}{Kicking team (factor)}
    \item{kicker}{Kicker's name (character)}
    \item{home_away}{Kicking team was \code{Home} or \code{Away} (factor)}
    \item{quarter}{Quarter, including overtime (factor)}
    \item{distance}{Kick distance, yards}
    \item{result}{\code{Made}, \code{Missed}, or \code{Blocked} (factor)}
    \item{made}{\code{Yes} if made (factor)}
    \item{roof}{\code{Outdoors}, \code{Dome}, or \code{Retractable (closed)} (factor)}
    \item{surface}{\code{Grass} or \code{Artificial turf} (factor)}
    \item{temperature}{Game-time temperature, degrees F; \code{NA} indoors}
    \item{wind_mph}{Wind speed, mph; \code{NA} indoors}
    \item{score_diff}{Kicking team's score minus opponent's before the kick}
    \item{seconds_left}{Seconds remaining in regulation}
  }
}
\details{
Temperature and wind are recorded only for open-air games. The few 65-70 yard attempts are end-of-half tries.
}
\section{Design}{
A complete season, best treated as a sample from the ongoing process of NFL field goal kicking. Each kicker attempts many kicks, so attempts by the same kicker are not fully independent.
}
\section{Suggested questions}{
Is the success rate lower outdoors than in domes? How much does success fall as distance increases? Are kicks on grass more often missed than on turf?
}
\source{
nflverse play-by-play data, \url{https://github.com/nflverse/nflverse-data}. Data retrieved December 2026.
}
\examples{
boxplot(distance ~ made, data = field_goals)
table(field_goals$roof, field_goals$made)
}
\keyword{datasets}
