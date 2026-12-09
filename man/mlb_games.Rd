\name{mlb_games}
\alias{mlb_games}
\docType{data}
\title{Major League Baseball Games, 2025 Season}
\description{
Every regular-season Major League Baseball game in 2025, with attendance, game length, scoring, and game conditions.
}
\usage{mlb_games}
\format{
  A data frame with 2,430 rows (one per game). Variables:
  \describe{
    \item{date}{Game date (Date)}
    \item{month}{Month (factor)}
    \item{day_of_week}{Day of the week (factor)}
    \item{home_team}{Home team (factor)}
    \item{visitor}{Visiting team (factor)}
    \item{league}{\code{AL}, \code{NL}, or \code{Interleague} (factor)}
    \item{time_of_day}{\code{Day} or \code{Night} game (factor)}
    \item{attendance}{Paid attendance}
    \item{duration_min}{Game length, minutes}
    \item{home_score}{Runs scored by the home team}
    \item{visitor_score}{Runs scored by the visiting team}
    \item{total_runs}{Runs by both teams}
    \item{total_hits}{Hits by both teams}
    \item{homers}{Home runs by both teams}
    \item{strikeouts}{Strikeouts by both teams}
    \item{errors}{Errors by both teams}
    \item{extra_innings}{Game went past nine innings (factor)}
    \item{home_win}{Home team won (factor)}
  }
}
\details{
A few games were played at special neutral sites: the Speedway Classic at Bristol Motor Speedway (91,032 fans, the largest crowd) and the Little League Classic in Williamsport, Pennsylvania (2,518, the smallest). The Rays played the season in a minor-league park after hurricane damage, and the Athletics played in Sacramento, so their attendance is low.
}
\section{Design}{
A complete season, best treated as a sample from the ongoing process of MLB games. Each team appears in 162 games, so games are not fully independent.
}
\section{Suggested questions}{
Do night games draw larger crowds than day games? Is there a home-field advantage? Are higher-scoring games longer?
}
\source{
The information used here was obtained free of charge from and is copyrighted by Retrosheet. Interested parties may contact Retrosheet at \url{https://www.retrosheet.org}.
}
\examples{
boxplot(attendance ~ day_of_week, data = mlb_games)
plot(duration_min ~ total_runs, data = mlb_games)
}
\keyword{datasets}
