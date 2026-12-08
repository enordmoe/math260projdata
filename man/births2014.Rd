\name{births2014}
\alias{births2014}
\docType{data}
\title{U.S. Births, 2014}
\description{
A random sample of 1,000 births in the United States in 2014 from the CDC's national natality records, with parents' ages, pregnancy length, prenatal care, and birth weight.
}
\usage{births2014}
\format{
  A data frame with 1,000 rows (one per birth). Variables:
  \describe{
    \item{father_age}{Father's age, years}
    \item{mother_age}{Mother's age, years}
    \item{mature}{Mother 35 or older (factor)}
    \item{weeks}{Length of pregnancy, weeks}
    \item{premature}{\code{Full term} or \code{Premie} (born before 37 weeks) (factor)}
    \item{visits}{Number of prenatal care visits}
    \item{weight_gained}{Mother's weight gain during pregnancy, pounds}
    \item{birth_weight}{Baby's birth weight, pounds}
    \item{low_birth_weight}{Under 5.5 pounds (factor)}
    \item{sex}{Baby's sex (factor)}
    \item{smoker}{Mother smoked during pregnancy (factor)}
    \item{marital}{Mother married (factor)}
    \item{white_mom}{Mother is White (factor)}
  }
}
\details{
One father's age of 85 was set to \code{NA} as implausible. Very low birth weights belong to very premature births and are genuine.
}
\section{Design}{
A simple random sample from all U.S. births in 2014. Results generalize to U.S. births that year. Smoking was not randomly assigned, so differences between smokers and nonsmokers show association, not causation.
}
\section{Suggested questions}{
Do babies of mothers who smoked weigh less at birth? Is mother's weight gain related to birth weight? Are older mothers more likely to deliver early?
}
\source{
CDC National Center for Health Statistics, natality data; via the \code{openintro} R package (\code{births14}).
}
\examples{
boxplot(birth_weight ~ smoker, data = births2014)
plot(birth_weight ~ weeks, data = births2014)
}
\keyword{datasets}
