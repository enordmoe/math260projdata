\name{spotify_songs}
\alias{spotify_songs}
\docType{data}
\title{Audio Features of Songs on Spotify}
\description{
A random sample of 2,000 songs from Spotify playlists with audio features
computed by Spotify's algorithm and the playlist genre.
}
\usage{spotify_songs}
\format{
  A data frame with 2,000 rows (one per song). Variables:
  \describe{
    \item{track}{Song title (character)}
    \item{artist}{Performing artist (character)}
    \item{genre}{Playlist genre: \code{edm}, \code{latin}, \code{pop}, \code{r&b},
    \code{rap}, \code{rock} (factor)}
    \item{subgenre}{Playlist subgenre, 24 levels (factor)}
    \item{mode}{Modality of the track: \code{Major} or \code{Minor} (factor)}
    \item{popularity}{Spotify popularity index (0--100)}
    \item{danceability}{Danceability score (0--1)}
    \item{energy}{Energy score (0--1)}
    \item{valence}{Musical positiveness (0--1); high values sound happy}
    \item{tempo}{Tempo in beats per minute}
    \item{duration}{Track length in minutes}
  }
}
\details{
Duplicate track IDs were removed before drawing a simple random sample of
2,000 songs (seed 260) from about 28,000 unique tracks collected from Spotify
playlists in January 2020.
}
\source{
Spotify Web API via the spotifyr package, compiled by Kaylin Pavlik;
TidyTuesday archive (2020-01-21),
\url{https://github.com/rfordatascience/tidytuesday}. Data retrieved July 2026.
}
\examples{
boxplot(danceability ~ genre, data = spotify_songs)
}
\keyword{datasets}

