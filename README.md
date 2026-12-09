# math260projdata

Forty-three datasets prepared for the Math 260 (Applied Statistics) poster project.
Every dataset meets the project's data requirements:

- at least **3 categorical** and **3 quantitative** variables,
- at least **100 cases**,
- **one clearly defined unit per row**.

Data were extracted from public online sources (NORC, the OECD, the CDC,
Retrosheet, nflverse, FiveThirtyEight, the TidyTuesday archive, Our World in
Data, NASA, the CORGIS project, and others), then cleaned and restructured for
classroom use. Each dataset's help page documents every variable, the original
source, and all cleaning steps.

## Installation

```r
# install.packages("remotes")   # once, if needed
remotes::install_github("enordmoe/math260projdata")
```

## Usage

```r
library(math260projdata)

?math260projdata        # overview of all 43 datasets, grouped by study design
?gss2024                # documentation for any single dataset

library(mosaic)
gf_boxplot(income ~ college_degree, data = gss2024)
t.test(income ~ college_degree, data = gss2024)
```

## Samples, experiments, and processes

These datasets come from random samples, randomized experiments, or ongoing
processes, so both confidence intervals and hypothesis tests have a clear meaning.
Each new help page has a **Design** section explaining how the data were
collected and what conclusions they support, plus **Suggested questions**.

### Random samples (results generalize to a population)

| Dataset | One row is a... | n | Topic |
|---|---|---|---|
| `gss2024` | U.S. adult | 3,197 | General Social Survey 2024 — income, education, happiness, health |
| `pisa_usa` | U.S. 15-year-old | 4,552 | PISA 2022 math, reading, science scores |
| `yrbs` | high school student | 2,000 | Youth Risk Behavior Survey 2013 — activity, sleep, screen time |
| `acs2012` | U.S. adult | 1,561 | American Community Survey 2012 — income, work, commuting |
| `births2014` | U.S. birth | 1,000 | birth weight, pregnancy length, prenatal care |
| `nyc_flights` | flight | 2,000 | NYC departures 2023 with weather and aircraft |
| `hotel_bookings` | booking | 2,000 | hotel stays, prices, cancellations |
| `lending_club` | loan | 2,000 | peer-to-peer personal loans and interest rates |
| `tornadoes` | tornado | 2,000 | U.S. tornadoes 2000–2022 — strength, size, casualties |
| `chess_games` | game | 2,000 | online chess — ratings, openings, outcomes |
| `pumpkins` | pumpkin entry | 2,000 | giant pumpkin weigh-offs |
| `marathon` | Boston 2014 finisher | 2,500 | sports |
| `spotify_songs` | song | 2,000 | music |
| `board_games` | board game | 2,000 | gaming |
| `video_games` | video game | 2,500 | gaming & sales |
| `meteorites` | meteorite | 1,500 | earth science |
| `olympians` | Olympic athlete | 2,500 | sports |

### Randomized experiments (support cause-and-effect conclusions)

| Dataset | One row is a... | n | Topic |
|---|---|---|---|
| `job_training` | participant | 722 | National Supported Work job-training experiment |
| `class_size` | student | 6,325 | Project STAR small-class experiment |
| `licorice_trial` | patient | 235 | licorice gargle vs. placebo for sore throat |
| `help_trial` | patient | 453 | HELP clinic vs. usual care for adults in detox |
| `word_club` | student | 818 | Big Word Club vocabulary program (school-randomized) |

### Ongoing processes (a full season or period, treated as a sample from the process)

| Dataset | One row is a... | n | Topic |
|---|---|---|---|
| `field_goals` | attempt | 1,166 | every NFL field goal attempt, 2024 |
| `mlb_games` | game | 2,430 | every MLB game, 2025 — attendance, length, scoring |
| `himalaya` | expedition | 882 | Himalayan expeditions 2020–2024 |
| `hawks` | hawk | 893 | three hawk species on fall migration in Iowa |
| `coffee` | graded coffee lot | 1,337 | food & global trade |
| `coasters` | roller coaster | 1,207 | engineering |

## Complete populations and collections

These contain a whole population or a complete list rather than a random
sample, so their summaries are exact and there is no sampling error. Inference
still works if students ask whether an observed difference or relationship
could be explained by chance alone, which is what a randomization test checks.
Confidence intervals are harder to interpret, because there is no larger
population for them to estimate. Each help page explains this under
**Inference with population data**.

| Dataset | One row is a... | n | Topic |
|---|---|---|---|
| `astronauts` | astronaut | 564 | space exploration |
| `bechdel` | film | 1,776 | film & gender representation |
| `billionaires` | billionaire (2014) | 1,653 | wealth & inequality |
| `colleges` | US institution | 727 | education & earnings |
| `counties` | US county | 3,139 | demographics |
| `countries` | country (2018) | 164 | development & emissions |
| `happiness` | country (2023) | 137 | wellbeing |
| `hollywood` | film | 3,206 | movie economics |
| `house_2022` | congressional district | 435 | civics & elections |
| `ikea` | furniture product | 2,746 | design & pricing |
| `nobel` | prize award | 911 | history of science |
| `starbucks` | menu item | 1,147 | nutrition |
| `superbowl_ads` | commercial | 228 | media & advertising |
| `volcanoes` | volcano | 958 | earth science |
| `wind_projects` | wind project | 1,223 | energy & engineering |

## Notes for instructors

- Random samples were drawn with `set.seed(260)`; the full preparation script
  is in `data-raw/prep.R`, so every dataset can be regenerated or updated from
  its source.
- Clustered designs are flagged on their help pages (`pisa_usa`, `yrbs`,
  `class_size`, `word_club`): course methods treat students as independent,
  so their standard errors are somewhat too small.
- Several help pages flag discussion-worthy features: selection effects
  (`marathon`, `video_games`, `colleges`), statistical vs. practical
  significance (`counties`), skewness and log transformations (`meteorites`,
  `billionaires`, `job_training`, `acs2012`), structural missing values
  (`field_goals`, `gss2024`), and a genuine null result (`word_club`).
- Survey weights are included for `gss2024` and `pisa_usa` but are not needed
  for class analyses.

## License

Package and documentation: CC BY 4.0. The underlying data remain subject to
the terms of their original sources, credited on each help page. MLB data: the
information used here was obtained free of charge from and is copyrighted by
Retrosheet. Interested parties may contact Retrosheet at www.retrosheet.org.
