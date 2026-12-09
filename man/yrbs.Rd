\name{yrbs}
\alias{yrbs}
\docType{data}
\title{Youth Risk Behavior Survey, 2013}
\description{
A random sample of 2,000 U.S. high school students from the 2013 national Youth Risk Behavior Survey (CDC), with self-reported height, weight, physical activity, sleep, screen time, and safety behaviors.
}
\usage{yrbs}
\format{
  A data frame with 2,000 rows (one per student). Variables:
  \describe{
    \item{age}{Age in years (13-18)}
    \item{gender}{\code{Female} or \code{Male} (factor)}
    \item{grade}{Grade 9-12 (factor)}
    \item{hispanic}{Hispanic or Latino (factor)}
    \item{race}{Race; \code{NA} for students reporting more than one race or none (factor)}
    \item{height_cm}{Self-reported height, cm}
    \item{weight_kg}{Self-reported weight, kg}
    \item{bmi}{Body mass index computed from height and weight}
    \item{helmet}{How often wore a bicycle helmet, past 12 months (factor)}
    \item{texting_driving}{Days texted while driving, past 30 days (factor)}
    \item{active_days}{Days physically active at least 60 minutes, past 7 days}
    \item{strength_days}{Days of muscle-strengthening exercise, past 7 days}
    \item{tv_hours}{Hours of TV on an average school day (factor)}
    \item{sleep_hours}{Hours of sleep on an average school night (factor)}
  }
}
\details{
Heights were converted from meters to centimeters. All measures are self-reported, so a few extreme heights and weights may be reporting errors. Response levels were put in a logical order.
}
\section{Design}{
The YRBS is a three-stage cluster sample of public and private high schools; within selected schools, whole classes complete an anonymous questionnaire. A simple random sample of 2,000 students with height and weight recorded was drawn from the 13,583 in \code{openintro::yrbss}. Results describe U.S. high school students, with somewhat understated standard errors because of clustering.
}
\section{Suggested questions}{
Do boys and girls differ in the number of active days per week? Is sleep associated with screen time? How well does height predict weight?
}
\source{
Centers for Disease Control and Prevention, Youth Risk Behavior Surveillance System, \url{https://www.cdc.gov/yrbs/}; via the \code{openintro} R package (\code{yrbss}).
}
\examples{
boxplot(active_days ~ gender, data = yrbs)
plot(weight_kg ~ height_cm, data = yrbs, cex = 0.4)
}
\keyword{datasets}
