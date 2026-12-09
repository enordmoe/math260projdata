\name{gss2024}
\alias{gss2024}
\docType{data}
\title{General Social Survey, 2024}
\description{
Adults in the 2024 General Social Survey (GSS), a national probability sample of U.S. households run by NORC at the University of Chicago since 1972, with demographics, work, income, well-being, and party identification.
}
\usage{gss2024}
\format{
  A data frame with 3,197 rows (one per respondent). Variables:
  \describe{
    \item{sex}{\code{Female} or \code{Male} (factor)}
    \item{age}{Age in years (89 means 89 or older)}
    \item{degree}{Highest degree, five ordered levels (factor)}
    \item{educ_years}{Years of schooling completed (0-20)}
    \item{marital}{Marital status (factor)}
    \item{children}{Number of children ever had (8 means 8 or more)}
    \item{siblings}{Number of brothers and sisters (6 means 6 or more)}
    \item{region}{Census region (factor)}
    \item{race}{\code{White}, \code{Black}, or \code{Other}, as asked by the GSS (factor)}
    \item{work_status}{Labor force status last week (factor)}
    \item{hours_worked}{Hours worked last week; \code{NA} if not working (89 means 89 or more)}
    \item{income}{Family income, thousands of inflation-adjusted dollars (top-coded at about 139)}
    \item{occ_prestige}{Socioeconomic index of the respondent's occupation (about 9-93)}
    \item{tv_hours}{Hours of television watched on an average day}
    \item{happy}{General happiness: \code{Not too happy}, \code{Pretty happy}, \code{Very happy} (factor)}
    \item{health}{Self-rated health, \code{Poor} to \code{Excellent} (factor)}
    \item{party}{Party identification: \code{Democrat}, \code{Independent} (including leaners), \code{Republican}, \code{Other party} (factor)}
    \item{college_degree}{\code{Yes} if a bachelor's or graduate degree (factor)}
    \item{weight}{GSS post-stratification weight (\code{wtssps}); not needed for class analyses}
  }
}
\details{
Missing-value codes (don't know, refused, not asked) were converted to \code{NA}. Some questions are asked of only a random part of the sample (\code{tv_hours} about two-thirds), so their \code{NA}s are by design. \code{hours_worked} is \code{NA} for people not working. Fourteen implausible \code{tv_hours} values above 20 hours per day (21-24, probably counting a TV left on in the background) were set to \code{NA}. 112 respondents missing age were removed.
}
\section{Design}{
A probability sample: households were selected at random and one adult per household was interviewed (in person or on the web). Results can be generalized to U.S. adults, with the usual caveat about nonresponse. The GSS also provides weights that correct for unequal selection chances; unweighted analyses, as taught in this course, give close but not identical estimates.
}
\section{Suggested questions}{
Do college graduates report higher family incomes, and by how much? Is happiness associated with self-rated health? Do Democrats and Republicans differ in hours of TV watched?
}
\source{
Davern, M., Bautista, R., Freese, J., Herd, P., and Morgan, S. L. General Social Survey 1972-2024. NORC at the University of Chicago, \url{https://gss.norc.org}; data obtained from the \code{gssr} package by Kieran Healy, \url{https://github.com/kjhealy/gssr}.
}
\examples{
boxplot(income ~ college_degree, data = gss2024)
table(gss2024$happy, gss2024$health)
}
\keyword{datasets}
