\name{board_games}
\alias{board_games}
\docType{data}
\title{Board Game Ratings from BoardGameGeek}
\description{
A random sample of 2,000 board games published 1950--2016 with at least 100
user ratings on BoardGameGeek.
}
\usage{board_games}
\format{
  A data frame with 2,000 rows (one per game). Variables:
  \describe{
    \item{name}{Game name (character)}
    \item{category}{Primary category (first listed), e.g. \code{Card Game},
    \code{Wargame} (factor)}
    \item{mechanic}{Primary mechanic (first listed), e.g. \code{Dice Rolling} (factor)}
    \item{decade}{Decade of publication (factor)}
    \item{year}{Year published}
    \item{avg_rating}{Average user rating (1--10)}
    \item{users_rated}{Number of users who rated the game}
    \item{playing_time}{Listed playing time in minutes}
    \item{min_players}{Minimum number of players}
    \item{max_players}{Maximum number of players}
    \item{min_age}{Publisher's minimum recommended age}
  }
}
\details{
Games with fewer than 100 ratings were excluded, then a simple random sample
of 2,000 was drawn (seed 260). Where a game lists several categories or
mechanics, only the first was kept, which simplifies analysis at the cost of
some information. BoardGameGeek codes unspecified values as 0; zeros in
\code{playing_time}, \code{min_players}, \code{max_players}, and
\code{min_age} were recoded to \code{NA}.
}
\source{
BoardGameGeek via the TidyTuesday archive (2019-03-12),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
plot(avg_rating ~ year, data = board_games)
}
\keyword{datasets}

