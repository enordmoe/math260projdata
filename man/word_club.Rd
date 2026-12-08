\name{word_club}
\alias{word_club}
\docType{data}
\title{Big Word Club Vocabulary Trial}
\description{
Pre-kindergarten and kindergarten students in a study of the Big Word Club, an online vocabulary program. Schools were randomly assigned to use the program or not, and students were tested before and after.
}
\usage{word_club}
\format{
  A data frame with 818 rows (one per student). Variables:
  \describe{
    \item{school_id}{School identifier (factor)}
    \item{teacher_id}{Teacher identifier (factor)}
    \item{group}{\code{Control} or \code{Big Word Club} (assigned by school) (factor)}
    \item{gender}{Student gender (factor)}
    \item{grade}{\code{Pre-K} or \code{Kindergarten} (factor)}
    \item{school_type}{\code{Public} or \code{Private} (factor)}
    \item{title1}{School receives Title I funding (factor)}
    \item{esl}{Student observed to be learning English (factor)}
    \item{age_months}{Age in months}
    \item{pct_free_lunch}{Percent of the school's students on free or reduced-price lunch}
    \item{score_pre}{Vocabulary score before the program}
    \item{score_post}{Vocabulary score after the program; \code{NA} if not tested}
    \item{gain}{\code{score_post} minus \code{score_pre}}
    \item{ppvt}{Peabody Picture Vocabulary Test score}
  }
}
\details{
Scores flagged as invalid by the testers were set to \code{NA}. About a quarter of students have no post-test.
}
\section{Design}{
A cluster-randomized experiment: whole schools, not individual students, were randomly assigned. Treatment effects are causal, but students in the same school are not independent, so standard errors from course methods are too small.
}
\section{Suggested questions}{
Did Big Word Club students gain more vocabulary than control students? Do kindergartners gain more than pre-K students? How strongly do pre-test scores predict post-test scores?
}
\source{
Johnson, A. A., Ott, M. Q., and Dogucu, M. (2022). \emph{Bayes Rules! An Introduction to Applied Bayesian Modeling}. CRC Press; data from the \code{bayesrules} R package (\code{big_word_club}).
}
\examples{
boxplot(gain ~ group, data = word_club)
plot(score_post ~ score_pre, data = word_club)
}
\keyword{datasets}
