\name{chess_games}
\alias{chess_games}
\docType{data}
\title{Online Chess Games on Lichess}
\description{
A random sample of 2,000 games played on the free online chess site Lichess.org, with player ratings, time controls, openings, and outcomes.
}
\usage{chess_games}
\format{
  A data frame with 2,000 rows (one per game). Variables:
  \describe{
    \item{rated}{\code{Rated} or \code{Casual} game (factor)}
    \item{time_control}{Lichess speed category: \code{Blitz}, \code{Rapid}, \code{Classical} (factor)}
    \item{base_minutes}{Starting time on each clock, minutes}
    \item{increment_sec}{Seconds added per move}
    \item{turns}{Number of moves (by both players) in the game}
    \item{white_rating}{Rating of the player with the white pieces}
    \item{black_rating}{Rating of the player with the black pieces}
    \item{rating_diff}{White rating minus black rating}
    \item{winner}{\code{White}, \code{Black}, or \code{Draw} (factor)}
    \item{victory_status}{How the game ended (factor)}
    \item{opening}{Opening family; twelve most common kept, rest \code{Other} (factor)}
    \item{opening_moves}{Number of moves in the named opening}
  }
}
\details{
Duplicate games in the source were removed before sampling.
}
\section{Design}{
A random sample of games from a larger collection of about 20,000 Lichess games (collected around 2017), so it can be treated as a sample from the process of online games among similar players. Some players appear in several games.
}
\section{Suggested questions}{
Does the higher-rated player win more often? Does white have an advantage? Are rated games longer than casual ones?
}
\source{
Mitchell J., Chess Game Dataset (Lichess), Kaggle; via the TidyTuesday archive (2024-10-01), \url{https://github.com/rfordatascience/tidytuesday}.
}
\examples{
boxplot(turns ~ rated, data = chess_games)
table(chess_games$winner)
}
\keyword{datasets}
