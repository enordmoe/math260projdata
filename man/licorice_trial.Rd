\name{licorice_trial}
\alias{licorice_trial}
\docType{data}
\title{Licorice Gargle Trial for Post-Surgery Sore Throat}
\description{
Adults having elective chest surgery who were randomly assigned to gargle with licorice solution or sugar water before anesthesia, with sore-throat ratings afterward.
}
\usage{licorice_trial}
\format{
  A data frame with 235 rows (one per patient). Variables:
  \describe{
    \item{treatment}{\code{Sugar water} (placebo) or \code{Licorice} (randomly assigned) (factor)}
    \item{gender}{Patient gender (factor)}
    \item{age}{Age, years}
    \item{bmi}{Body mass index}
    \item{asa_class}{American Society of Anesthesiologists health class (factor)}
    \item{smoking}{\code{Never}, \code{Past}, \code{Current} (factor)}
    \item{surgery_size}{\code{Small}, \code{Medium}, \code{Large} (factor)}
    \item{sore_throat_30min}{Sore-throat pain 30 minutes after surgery, 0 (none) to 10 (worst)}
    \item{sore_throat_90min}{Pain at 90 minutes}
    \item{sore_throat_4hr}{Pain at 4 hours}
    \item{sore_throat_day1}{Pain the morning after surgery}
    \item{any_sore_throat_4hr}{Any sore throat (pain above 0) at 4 hours (factor)}
    \item{cough_30min}{Any coughing 30 minutes after surgery (factor)}
  }
}
\details{
Pain scores are mostly 0 and strongly right-skewed. Comparing the proportion with \emph{any} sore throat between groups, as the original researchers did, is often clearer than comparing means.
}
\section{Design}{
A randomized, double-blind, placebo-controlled trial, so differences between groups can be attributed to the gargle. Results apply to similar surgical patients.
}
\section{Suggested questions}{
Did licorice reduce the proportion of patients with a sore throat? Do current smokers report more throat pain? Is the treatment effect still visible the next morning?
}
\source{
Ruetzler, K. et al. (2013). A randomized, double-blind comparison of licorice versus sugar-water gargle for prevention of postoperative sore throat. \emph{Anesthesia & Analgesia} 117, 614-621; via the \code{medicaldata} R package.
}
\examples{
table(licorice_trial$treatment, licorice_trial$any_sore_throat_4hr)
boxplot(sore_throat_30min ~ treatment, data = licorice_trial)
}
\keyword{datasets}
