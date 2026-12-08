\name{pisa_usa}
\alias{pisa_usa}
\docType{data}
\title{PISA 2022: U.S. 15-Year-Olds}
\description{
Math, reading, and science scores of U.S. students in the 2022 Programme for International Student Assessment (PISA), with family and home-resource variables.
}
\usage{pisa_usa}
\format{
  A data frame with 4,552 rows (one per student). Variables:
  \describe{
    \item{school_id}{School identifier (factor; about 30 students per school)}
    \item{gender}{\code{Female} or \code{Male} (factor)}
    \item{math}{PISA mathematics score (OECD mean about 470 in 2022)}
    \item{reading}{PISA reading score}
    \item{science}{PISA science score}
    \item{escs}{PISA index of economic, social and cultural status (0 = OECD average; higher is more advantaged)}
    \item{books}{Books in the home: \code{0-10}, \code{11-100}, \code{More than 100} (factor)}
    \item{own_room}{Student has own room (factor)}
    \item{computer}{Computer at home for schoolwork (factor)}
    \item{internet}{Internet at home (factor)}
    \item{tvs}{Number of televisions at home (factor)}
    \item{cars}{Number of cars at home (factor)}
    \item{mother_educ}{Mother's highest education level (factor)}
    \item{weight}{PISA student sampling weight}
  }
}
\details{
Scores are as provided by the \code{learningtower} package, built from the PISA plausible values. Students missing any of the three scores were removed. The original eight-level books variable was collapsed to three levels.
}
\section{Design}{
A two-stage probability sample: schools were randomly selected, then students within them. Results generalize to U.S. 15-year-olds in school. Because students are clustered within schools, students from the same school are more alike than a simple random sample would be, so standard errors from course methods are somewhat too small. Treat p-values near 0.05 with caution.
}
\section{Suggested questions}{
Is having more than 100 books at home associated with higher reading scores? Do boys and girls differ in math? How strongly does family background (\code{escs}) predict science scores?
}
\source{
OECD PISA 2022 Database, \url{https://www.oecd.org/pisa/data/}; data obtained from the \code{learningtower} R package (Wang et al.), \url{https://github.com/kevinwang09/learningtower}.
}
\examples{
boxplot(reading ~ books, data = pisa_usa)
plot(math ~ escs, data = pisa_usa, cex = 0.3)
}
\keyword{datasets}
