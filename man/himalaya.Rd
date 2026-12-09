\name{himalaya}
\alias{himalaya}
\docType{data}
\title{Himalayan Mountaineering Expeditions, 2020-2024}
\description{
Mountaineering expeditions to peaks in the Nepal Himalaya from 2020 to 2024, with team size, staff, use of supplemental oxygen, and outcomes.
}
\usage{himalaya}
\format{
  A data frame with 882 rows (one per expedition). Variables:
  \describe{
    \item{expedition_id}{Himalayan Database expedition ID (character)}
    \item{year}{Year}
    \item{season}{\code{Spring}, \code{Autumn}, or \code{Summer/Winter} (factor)}
    \item{peak}{Peak name (character)}
    \item{everest}{Expedition to Mount Everest (factor)}
    \item{peak_height}{Height of the peak, meters}
    \item{host}{Permit country (factor)}
    \item{nation}{Expedition's home country; five most common kept (factor)}
    \item{members}{Number of team members (excluding hired staff)}
    \item{hired_staff}{Number of hired staff (mainly Sherpa guides)}
    \item{total_days}{Days from base camp to the end of the expedition; often not recorded}
    \item{days_to_summit}{Days from base camp to the summit; \code{NA} if no summit}
    \item{highpoint}{Highest altitude reached, meters}
    \item{success}{At least one member reached the summit (factor)}
    \item{oxygen}{Supplemental oxygen used (factor)}
    \item{commercial}{Commercially organized expedition (factor)}
    \item{any_deaths}{A member or staff person died (factor)}
  }
}
\details{
The source codes unknown team sizes, days, and high points as 0; these were recoded to \code{NA}. Five expeditions listing more days to the summit than total days have \code{total_days} set to \code{NA}.
}
\section{Design}{
Every expedition recorded in these five years, best treated as a sample from the ongoing process of Himalayan climbing. Popular peaks such as Everest and Ama Dablam account for many expeditions.
}
\section{Suggested questions}{
Are expeditions that use oxygen more likely to succeed? Do commercial expeditions hire more staff per member? Does success differ between spring and autumn?
}
\source{
The Himalayan Database, \url{https://www.himalayandatabase.com}; via the TidyTuesday archive (2025-01-21).
}
\examples{
table(himalaya$oxygen, himalaya$success)
plot(hired_staff ~ members, data = himalaya)
}
\keyword{datasets}
