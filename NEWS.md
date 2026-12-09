# math260projdata 2.0.0

Twenty new datasets chosen for inference, each with at least four
quantitative and three categorical variables. Every new help page has a
**Design** section (how the data were sampled or randomized, and what
conclusions they support) and **Suggested questions**.

* Random samples: `gss2024`, `pisa_usa`, `yrbs`, `acs2012`, `births2014`,
  `nyc_flights`, `hotel_bookings`, `lending_club`, `tornadoes`,
  `chess_games`, `pumpkins`.
* Randomized experiments: `job_training`, `class_size`, `licorice_trial`,
  `help_trial`, `word_club`.
* Ongoing processes: `field_goals` (NFL 2024), `mlb_games` (MLB 2025),
  `himalaya`, `hawks`.

Cleaning highlights: GSS and PISA missing-value codes converted to `NA`;
sentinel zeros recoded in `himalaya` and `pumpkins`; impossible
species-specific hawk measurements removed; chart-inconsistent pumpkin
measurements and miscoded STAR ages set to `NA`; multi-state tornadoes
counted once; duplicate chess games and hotel bookings removed.

Existing datasets: no data values changed. Fifteen help pages for
complete populations or complete lists gain an **Inference with population
data** section: hypothesis tests are framed as asking whether an observed
difference could be explained by chance alone (as in a randomization test),
with guidance on why confidence intervals are harder to interpret. The
package overview (`?math260projdata`) and README now group all 43 datasets
by study design.

# math260projdata 1.1.2

* All character columns and factor levels are now explicitly declared
  UTF-8, eliminating the harmless but noisy encoding warnings some users
  saw during installation. No data values changed.

# math260projdata 1.1.1

* coasters: two impossible 902 m heights (data-entry errors in the source)
  recoded to NA and the affected rows dropped; n is now 1,207. Height and
  speed correlate at r = 0.89 as the help page describes.
* data-raw/prep.R: now the complete, audit-current script for all 23
  datasets (the 1.1.0 copy predated the audit fixes).

# math260projdata 1.1.0

Three new datasets:

* volcanoes (Smithsonian GVP; n = 958): the source's text
  last-eruption column ("Unknown" mixed with years) converted to a
  proper numeric variable.
* wind_projects (USGS/LBNL USWTDB; n = 1,223): -9999 sentinels recoded
  to NA; collapsed from turbine level to one row per project, since
  turbines within a project are identical (pseudo-replication).
* house_2022 (MIT Election Lab; n = 435): candidate-level returns
  aggregated to districts, with fusion-ticket votes summed per
  candidate before determining winners.

# math260projdata 1.0.0

First release under the new name. This package continues `stat260data`
(v1.0.1); the name change reflects its purpose: datasets for the Math 260
poster project. Relative to stat260data 1.0.1, this release also applies
the full data audit of July 2026:

* board_games: BoardGameGeek 0-sentinels in playing_time, min_players,
  max_players, and min_age recoded to NA.
* coasters: park column added (distinguishes identically-specified clone
  coasters); impossible zeros in speed/height/length recoded to NA and
  affected rows dropped; n is now 1,209.
* colleges: census region variable added.
* hollywood: one duplicate record and 29 films with zero worldwide gross
  (unreleased at scrape time) removed; n is now 3,206.
* ikea: fully identical color-variant rows collapsed; n is now 2,746.
* meteorites: mass no longer rounded (rounding had created a false zero).
* spotify_songs: one record with a missing track name excluded before
  sampling.
* superbowl_ads: three duplicate records removed; n is now 228.

# stat260data 1.0.1

* counties: CORGIS -1 missing-value sentinels recoded to NA.
* countries / happiness: blank UN region for Taiwan fixed.

# stat260data 1.0.0

* Initial release: 20 datasets.
