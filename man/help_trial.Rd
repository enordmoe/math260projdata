\name{help_trial}
\alias{help_trial}
\docType{data}
\title{HELP Clinical Trial for Adults in Detox}
\description{
Adults in a Boston detoxification unit in the HELP (Health Evaluation and Linkage to Primary Care) study, randomly assigned to a multidisciplinary clinic or usual care, with measures of depression, health, drinking, and social support.
}
\usage{help_trial}
\format{
  A data frame with 453 rows (one per patient). Variables:
  \describe{
    \item{treatment}{\code{Usual care} or \code{HELP clinic} (randomly assigned) (factor)}
    \item{sex}{Patient sex (factor)}
    \item{age}{Age, years}
    \item{race}{\code{Black}, \code{Hispanic}, \code{White}, \code{Other} (factor)}
    \item{substance}{Primary substance: \code{Alcohol}, \code{Cocaine}, \code{Heroin} (factor)}
    \item{homeless}{\code{Homeless} or \code{Housed} at enrollment (factor)}
    \item{linked_to_care}{Linked to primary medical care during the study (factor)}
    \item{depression}{CES-D depression score, 0-60 (higher is more depressed; 16 or more suggests depression)}
    \item{mental_health}{SF-36 mental health summary score (higher is better)}
    \item{physical_health}{SF-36 physical health summary score (higher is better)}
    \item{avg_drinks}{Average drinks per day, past 30 days}
    \item{max_drinks}{Most drinks on one day, past 30 days}
    \item{hospitalizations}{Lifetime hospitalizations for medical problems}
    \item{social_support}{Perceived social support from friends, 0-14}
  }
}
\details{
One patient reports 100 lifetime hospitalizations, far above the next largest (40); it is left as recorded.
}
\section{Design}{
A randomized clinical trial: patients were randomly assigned to the HELP clinic or usual care, so the effect on linkage to primary care is causal. The other measures were taken at enrollment, before treatment, and are observational.
}
\section{Suggested questions}{
Did the HELP clinic increase linkage to primary care? Do homeless patients report lower mental health? How are depression and mental health related?
}
\source{
Samet, J. H. et al. (2003). Linking alcohol- and drug-dependent adults to primary medical care: a randomized controlled trial of a multi-disciplinary health intervention in a detoxification unit. \emph{Addiction} 98, 509-516; via the \code{mosaicData} R package (\code{HELPrct}).
}
\examples{
table(help_trial$treatment, help_trial$linked_to_care)
plot(mental_health ~ depression, data = help_trial)
}
\keyword{datasets}
