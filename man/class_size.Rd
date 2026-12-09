\name{class_size}
\alias{class_size}
\docType{data}
\title{Project STAR Class-Size Experiment (Kindergarten)}
\description{
Kindergarten students in Tennessee's Project STAR (1985-86), randomly assigned to small classes, regular classes, or regular classes with a teacher's aide, with test scores in kindergarten and first grade.
}
\usage{class_size}
\format{
  A data frame with 6,325 rows (one per student). Variables:
  \describe{
    \item{school_id}{School identifier (factor; 79 schools)}
    \item{class_type}{\code{Small} (13-17 students), \code{Regular} (22-25), or \code{Regular with aide} (factor)}
    \item{gender}{Student gender (factor)}
    \item{ethnicity}{\code{White}, \code{Black}, \code{Other} (factor)}
    \item{free_lunch}{Qualified for free lunch (factor)}
    \item{school_type}{\code{Inner-city}, \code{Suburban}, \code{Rural}, \code{Urban} (factor)}
    \item{teacher_degree}{\code{Bachelor} or \code{Graduate} (factor)}
    \item{teacher_experience}{Teacher's years of experience}
    \item{age_months}{Approximate age in months in September 1985 (from birth quarter)}
    \item{read_k}{Kindergarten reading score (Stanford Achievement Test scaled score)}
    \item{math_k}{Kindergarten math score}
    \item{read_1}{First-grade reading score; \code{NA} if the student left the study}
    \item{math_1}{First-grade math score}
  }
}
\details{
First-grade scores are missing for students who left the study after kindergarten. Approximate ages below 55 or above 85 months (miscoded birth dates) were set to \code{NA}.
}
\section{Design}{
A randomized experiment: within each school, students and teachers were randomly assigned to class types, so score differences between class types can be attributed to class size. Because students are clustered in classrooms and schools, standard errors from course methods are somewhat too small.
}
\section{Suggested questions}{
Did students in small classes score higher in reading than those in regular classes? Do students on free lunch score lower? How strongly do kindergarten scores predict first-grade scores?
}
\source{
Word, E. et al. (1990). Student/Teacher Achievement Ratio (STAR): Tennessee's K-3 class size study. Tennessee State Department of Education; via the \code{AER} R package (\code{STAR}).
}
\examples{
boxplot(read_k ~ class_type, data = class_size)
plot(math_1 ~ math_k, data = class_size, cex = 0.3)
}
\keyword{datasets}
