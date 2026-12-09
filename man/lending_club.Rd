\name{lending_club}
\alias{lending_club}
\docType{data}
\title{Lending Club Personal Loans, 2018}
\description{
A random sample of 2,000 individual personal loans made through the Lending Club peer-to-peer lending platform in early 2018, with loan terms and borrower credit information.
}
\usage{lending_club}
\format{
  A data frame with 2,000 rows (one per loan). Variables:
  \describe{
    \item{loan_amount}{Amount borrowed, dollars}
    \item{interest_rate}{Interest rate, percent}
    \item{term}{\code{36 months} or \code{60 months} (factor)}
    \item{grade}{Lending Club credit grade, \code{A} (best) to \code{E-G} (factor)}
    \item{purpose}{Reason for the loan (factor)}
    \item{homeownership}{\code{Mortgage}, \code{Own}, or \code{Rent} (factor)}
    \item{income_verified}{Whether income was verified (factor)}
    \item{annual_income}{Borrower's annual income, thousands of dollars}
    \item{debt_to_income}{Monthly debt payments as a percent of income}
    \item{credit_lines}{Total credit lines ever opened}
    \item{credit_inquiries}{Credit inquiries in the past 12 months}
    \item{emp_length}{Years at current job (10 means 10 or more)}
    \item{state}{Borrower's state (character)}
  }
}
\details{
Joint applications were removed. Grades F and G were combined with E because there are very few of them. Grade is assigned by Lending Club and largely determines the interest rate.
}
\section{Design}{
A random sample of individual loans from a larger sample of 10,000 loans issued in January-March 2018. Results describe Lending Club loans in that period.
}
\section{Suggested questions}{
Do 60-month loans carry higher interest rates? Are renters more likely to take longer loans? How does debt-to-income relate to the interest rate?
}
\source{
Lending Club public loan data; via the \code{openintro} R package (\code{loans_full_schema}).
}
\examples{
boxplot(interest_rate ~ grade, data = lending_club)
plot(interest_rate ~ debt_to_income, data = lending_club, cex = 0.4)
}
\keyword{datasets}
