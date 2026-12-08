\name{job_training}
\alias{job_training}
\docType{data}
\title{National Supported Work Job-Training Experiment}
\description{
Men in the National Supported Work (NSW) Demonstration of the 1970s, randomly assigned to a job-training program or a control group, with earnings before and after the program.
}
\usage{job_training}
\format{
  A data frame with 722 rows (one per participant). Variables:
  \describe{
    \item{group}{\code{Control} or \code{Training} (randomly assigned) (factor)}
    \item{age}{Age, years}
    \item{educ_years}{Years of schooling}
    \item{race}{\code{Black}, \code{Hispanic}, \code{Other} (factor)}
    \item{married}{Married (factor)}
    \item{hs_degree}{Has a high school degree (factor)}
    \item{earn_1975}{Earnings in 1975 (before the program), dollars}
    \item{earn_1978}{Earnings in 1978 (after the program), dollars}
    \item{earn_change}{\code{earn_1978} minus \code{earn_1975}, dollars}
    \item{employed_1978}{Had any earnings in 1978 (factor)}
  }
}
\details{
This is the sample of men analyzed by LaLonde (1986), a famous dataset in the study of causal inference. Earnings are inflation-adjusted and very right-skewed, with many zeros.
}
\section{Design}{
A randomized experiment. Disadvantaged workers who volunteered were randomly assigned to receive training or not, so differences in later earnings can be attributed to the program. Results apply to similar volunteers, not to all workers.
}
\section{Suggested questions}{
Did training raise 1978 earnings? Were trainees more likely to be employed in 1978? Do 1975 earnings predict 1978 earnings?
}
\source{
LaLonde, R. (1986). Evaluating the econometric evaluations of training programs. \emph{American Economic Review} 76, 604-620; via the \code{DAAG} R package (\code{nswdemo}).
}
\examples{
boxplot(earn_1978 ~ group, data = job_training)
table(job_training$group, job_training$employed_1978)
}
\keyword{datasets}
