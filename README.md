# math260projdata

Twenty-three datasets prepared for the Math 260 (Applied Statistics) poster project.
Every dataset meets the project's data requirements:

- at least **3 categorical** and **3 quantitative** variables,
- at least **100 cases**,
- **one clearly defined unit per row** — no repeated measures on the same individual.

Data were extracted from public online sources (FiveThirtyEight, the TidyTuesday
archive, Our World in Data, NASA, the CORGIS project, the World Happiness
Report, and others), then cleaned and restructured for classroom use. Each
dataset's help page documents every variable, the original source, and all
cleaning steps.

## Installation

```r
# install.packages("remotes")   # once, if needed
remotes::install_github("enordmoe/math260projdata")
```

## Usage

```r
library(math260projdata)

?math260projdata        # overview of all 20 datasets
?coffee             # documentation for any single dataset

library(mosaic)
gf_boxplot(total_score ~ process, data = coffee)
```

## The datasets

| Dataset | One row is a... | n | Topic |
|---|---|---|---|
| `astronauts` | astronaut | 564 | space exploration |
| `bechdel` | film | 1,776 | film & gender representation |
| `billionaires` | billionaire (2014) | 1,653 | wealth & inequality |
| `board_games` | board game | 2,000 | gaming |
| `coasters` | roller coaster | 1,217 | engineering |
| `coffee` | graded coffee lot | 1,337 | food & global trade |
| `colleges` | US institution | 727 | education & earnings |
| `counties` | US county | 3,139 | demographics |
| `countries` | country (2018) | 164 | development & emissions |
| `happiness` | country (2023) | 137 | wellbeing |
| `house_2022` | congressional district | 435 | civics & elections |
| `hollywood` | film | 3,236 | movie economics |
| `ikea` | furniture product | 2,962 | design & pricing |
| `marathon` | Boston 2014 finisher | 2,500 | sports |
| `meteorites` | meteorite | 1,500 | earth science |
| `nobel` | prize award | 911 | history of science |
| `olympians` | Olympic athlete | 2,500 | sports |
| `spotify_songs` | song | 2,000 | music |
| `starbucks` | menu item | 1,147 | nutrition |
| `superbowl_ads` | commercial | 231 | media & advertising |
| `video_games` | video game | 2,500 | gaming & sales |
| `volcanoes` | volcano | 958 | earth science |
| `wind_projects` | wind project | 1,223 | energy & engineering |

## Notes for instructors

- Random samples were drawn with `set.seed(260)`; the full preparation script
  is in `data-raw/prep.R`, so every dataset can be regenerated or updated from
  its source.
- Several help pages flag discussion-worthy features: selection effects
  (`marathon`, `video_games`, `colleges`), statistical vs. practical
  significance (`counties`), skewness and log transformations (`meteorites`,
  `billionaires`), and derived categorical variables (`countries`).

## License

Package and documentation: CC BY 4.0. The underlying data remain subject to
the terms of their original sources, credited on each help page.
