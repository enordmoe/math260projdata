\name{video_games}
\alias{video_games}
\docType{data}
\title{Video Game Sales by Region}
\description{
A random sample of 2,500 video games (1980--2016) that sold at least 100,000
copies, with sales by world region.
}
\usage{video_games}
\format{
  A data frame with 2,500 rows (one per game). Variables:
  \describe{
    \item{game}{Game title (character)}
    \item{platform}{Console or platform of release, e.g. \code{Wii},
    \code{PS3}, \code{PC} (factor)}
    \item{genre}{Game genre, 12 levels (factor)}
    \item{publisher}{Publisher; twelve largest kept, rest \code{Other} (factor)}
    \item{year}{Year of release}
    \item{sales_na}{North American sales, millions of copies}
    \item{sales_eu}{European sales, millions of copies}
    \item{sales_japan}{Japanese sales, millions of copies}
    \item{sales_global}{Worldwide sales, millions of copies}
  }
}
\details{
Simple random sample of 2,500 (seed 260) from 16,291 games with a known
release year through 2016. Only games selling at least 100,000 copies appear
in the source, so the data are truncated from below -- worth mentioning when
interpreting averages. Regional sales are extremely right-skewed.
}
\source{
VGChartz.com scrape by GregorUT (Kaggle), mirrored at
\url{https://github.com/CodingwithO/VideoGameSales}. Data retrieved July 2026.
}
\examples{
boxplot(log10(sales_global) ~ genre, data = video_games, las = 2)
}
\keyword{datasets}

