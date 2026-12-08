# math260projdata: build all 43 datasets from raw downloads
# Base R only. Run from /home/claude.
raw <- function(f) file.path("raw", f)
outdir <- "math260projdata/data"
dir.create(outdir, recursive = TRUE, showWarnings = FALSE)
mark_utf8 <- function(d) {
  for (cn in names(d)) {
    if (is.character(d[[cn]])) Encoding(d[[cn]]) <- "UTF-8"
    if (is.factor(d[[cn]])) Encoding(levels(d[[cn]])) <- "UTF-8"
  }
  d
}
put <- function(obj, name) {
  obj <- mark_utf8(obj)   # declare UTF-8 so installs do not emit locale warnings
  assign(name, obj)
  save(list = name, file = file.path(outdir, paste0(name, ".rda")), compress = "xz")
  cat(sprintf("%-22s %5d rows  %2d cols\n", name, nrow(obj), ncol(obj)))
}
fct <- function(x) factor(trimws(as.character(x)))
num <- function(x) suppressWarnings(as.numeric(gsub("[$,%]", "", as.character(x))))
set.seed(260)

## 1. bechdel ------------------------------------------------------------------
d <- read.csv(raw("bechdel.csv"), check.names = FALSE)
b <- data.frame(
  title        = d$title,
  year         = d$year,
  result       = fct(ifelse(d$binary == "PASS", "Pass", "Fail")),
  test_detail  = fct(d$clean_test),
  decade       = fct(paste0(floor(d$year / 10) * 10, "s")),
  budget       = num(d[["budget_2013$"]]) / 1e6,
  domestic_gross = num(d[["domgross_2013$"]]) / 1e6,
  intl_gross   = num(d[["intgross_2013$"]]) / 1e6
)
b <- b[!is.na(b$budget) & !is.na(b$domestic_gross) & !is.na(b$intl_gross), ]
put(b, "bechdel")

## 2. coffee -------------------------------------------------------------------
d <- read.csv(raw("coffee.csv"))
alt <- num(d$altitude_mean_meters); alt[alt > 4500 | alt < 100] <- NA
co <- data.frame(
  country   = fct(d$country_of_origin),
  process   = fct(ifelse(d$processing_method %in% c("Washed / Wet", "Natural / Dry"),
                         d$processing_method, "Other/Unknown")),
  color     = fct(ifelse(d$color == "" | is.na(d$color), "Unknown", d$color)),
  aroma     = d$aroma, flavor = d$flavor, aftertaste = d$aftertaste,
  acidity   = d$acidity, body = d$body, balance = d$balance,
  total_score = d$total_cup_points,
  altitude  = alt
)
co <- co[!is.na(co$country) & co$total_score > 50, ]
put(co, "coffee")

## 3. spotify ------------------------------------------------------------------
d <- read.csv(raw("spotify.csv"))
d <- d[!duplicated(d$track_id) & !is.na(d$track_name), ]
d <- d[sample(nrow(d), 2000), ]
sp <- data.frame(
  track      = d$track_name,
  artist     = d$track_artist,
  genre      = fct(d$playlist_genre),
  subgenre   = fct(d$playlist_subgenre),
  mode       = fct(ifelse(d$mode == 1, "Major", "Minor")),
  popularity = d$track_popularity,
  danceability = d$danceability,
  energy     = d$energy,
  valence    = d$valence,
  tempo      = d$tempo,
  duration   = round(d$duration_ms / 60000, 2)
)
put(sp, "spotify_songs")

## 4. colleges (tuition + salary merge) ---------------------------------------
tu <- read.csv(raw("tuition.csv"))
sa <- read.csv(raw("salary.csv"))
m <- merge(tu, sa, by = "name")
cg <- data.frame(
  institution   = m$name,
  state         = fct(m$state),
  type          = fct(m$type),
  degree_length = fct(m$degree_length),
  tuition_in_state  = m$in_state_tuition,
  tuition_out_state = m$out_of_state_tuition,
  room_board    = m$room_and_board,
  early_career_pay = m$early_career_pay,
  mid_career_pay   = m$mid_career_pay,
  pct_stem      = m$stem_percent
)
reg <- as.character(state.region[match(m$state, state.name)])
reg[reg == "North Central"] <- "Midwest"
reg[m$state == "District of Columbia"] <- "South"
cg$region <- factor(reg)
cg <- cg[cg$type %in% c("Public", "Private"), ]
cg$type <- droplevels(cg$type)
put(cg, "colleges")

## 5. astronauts (collapse to one row per astronaut) ---------------------------
d <- read.csv(raw("astronauts.csv"))
first <- d[!duplicated(d$name), ]
agg <- aggregate(cbind(hours_mission, eva_hrs_mission) ~ name, data = d, FUN = sum)
last_year <- aggregate(year_of_mission ~ name, data = d, FUN = max)
a <- merge(first[, c("name", "sex", "year_of_birth", "nationality",
                     "military_civilian", "year_of_selection",
                     "total_number_of_missions")], agg, by = "name")
a <- merge(a, last_year, by = "name")
nat <- as.character(a$nationality)
top_nat <- names(sort(table(nat), decreasing = TRUE))[1:6]
ast <- data.frame(
  name        = a$name,
  sex         = fct(a$sex),
  nationality = fct(ifelse(nat %in% top_nat, nat, "Other")),
  background  = fct(a$military_civilian),
  birth_year  = a$year_of_birth,
  selection_year = a$year_of_selection,
  missions    = a$total_number_of_missions,
  total_hours = round(a$hours_mission, 1),
  eva_hours   = round(a$eva_hrs_mission, 1)
)
put(ast, "astronauts")

## 6. ikea ---------------------------------------------------------------------
d <- read.csv(raw("ikea.csv"))
d <- d[!duplicated(d$item_id), ]
ik0 <- data.frame(
  name     = d$name,
  category = fct(d$category),
  online   = fct(ifelse(d$sellable_online == "True", "Yes", "No")),
  other_colors = fct(ifelse(d$other_colors == "Yes", "Yes", "No")),
  price    = round(d$price * 0.27, 2),   # SAR -> USD at 0.27
  depth    = num(d$depth),
  height   = num(d$height),
  width    = num(d$width)
)
ik <- ik0[!duplicated(ik0), ]   # color variants share identical specs
put(ik, "ikea")

## 7. board_games --------------------------------------------------------------
d <- read.csv(raw("board_games.csv"))
d <- d[!is.na(d$users_rated) & d$users_rated >= 100, ]
d <- d[sample(nrow(d), 2000), ]
first_item <- function(x) fct(vapply(strsplit(as.character(x), ","),
                                     function(v) if (length(v)) trimws(v[1]) else NA_character_,
                                     character(1)))
for (cn in c("playing_time", "min_players", "max_players", "min_age"))
  d[[cn]][d[[cn]] == 0] <- NA   # BGG codes unspecified as 0
bg <- data.frame(
  name        = d$name,
  category    = first_item(d$category),
  mechanic    = first_item(d$mechanic),
  decade      = fct(paste0(floor(d$year_published / 10) * 10, "s")),
  year        = d$year_published,
  avg_rating  = round(d$average_rating, 2),
  users_rated = d$users_rated,
  playing_time = d$playing_time,
  min_players = d$min_players,
  max_players = d$max_players,
  min_age     = d$min_age
)
put(bg, "board_games")

## 8. nobel --------------------------------------------------------------------
d <- read.csv(raw("nobel.csv"))
d <- d[!duplicated(paste(d$laureate_id, d$prize_year, d$category)), ]
by_year <- as.numeric(substr(d$birth_date, 1, 4))
share <- as.numeric(sub("1/", "", d$prize_share))
nb <- data.frame(
  laureate  = d$full_name,
  category  = fct(d$category),
  gender    = fct(ifelse(d$laureate_type == "Organization", "Organization", d$gender)),
  type      = fct(d$laureate_type),
  year      = d$prize_year,
  age_at_award = d$prize_year - by_year,
  prize_share  = share
)
put(nb, "nobel")

## 9. meteorites ---------------------------------------------------------------
d <- read.csv(raw("meteorites.csv"))
d <- d[!is.na(d$mass) & d$mass > 0 & !is.na(d$year) &
       d$year >= 1800 & d$year <= 2013 & !is.na(d$lat) &
       !(d$lat == 0 & d$long == 0), ]
cl <- as.character(d$class)
grp <- ifelse(grepl("^Iron", cl), "Iron",
       ifelse(grepl("^L[0-9~]", cl), "L chondrite",
       ifelse(grepl("^H[0-9~]", cl), "H chondrite",
       ifelse(grepl("^LL", cl), "LL chondrite",
       ifelse(grepl("^C[A-Z]", cl), "Carbonaceous",
       ifelse(grepl("achondrite|Eucrite|Howardite|Diogenite|Ureilite", cl), "Achondrite",
              "Other"))))))
d$group <- grp
d <- d[sample(nrow(d), 1500), ]
mt <- data.frame(
  name   = d$name,
  class  = fct(d$group),
  fall   = fct(d$fall),
  hemisphere = fct(ifelse(d$lat >= 0, "Northern", "Southern")),
  mass   = d$mass,
  year   = d$year,
  latitude  = d$lat,
  longitude = d$long
)
put(mt, "meteorites")

## 10. olympics (one row per athlete-games, one games per athlete) -------------
d <- read.csv(raw("olympics.csv"))
d <- d[!is.na(d$age) & !is.na(d$height) & !is.na(d$weight) & d$year >= 1960, ]
d <- d[!duplicated(d$id), ]           # one row per athlete (first listed event)
d <- d[sample(nrow(d), 2500), ]
ol <- data.frame(
  name   = d$name,
  sex    = fct(d$sex),
  season = fct(d$season),
  sport  = fct(d$sport),
  medal  = fct(ifelse(is.na(d$medal) | d$medal == "", "None", d$medal)),
  age    = d$age,
  height = d$height,
  weight = d$weight,
  year   = d$year,
  country = d$team
)
put(ol, "olympians")

## 11. starbucks ---------------------------------------------------------------
d <- read.csv(raw("starbucks.csv"))
milk_lab <- c("0" = "None", "1" = "Nonfat", "2" = "2%", "3" = "Soy",
              "4" = "Coconut", "5" = "Whole")
sb <- data.frame(
  drink   = d$product_name,
  size    = fct(d$size),
  milk    = fct(milk_lab[as.character(d$milk)]),
  whip    = fct(ifelse(d$whip == 1, "Yes", "No")),
  calories = d$calories,
  sugar    = d$sugar_g,
  total_fat = num(d$total_fat_g),
  sodium   = d$sodium_mg,
  caffeine = num(d$caffeine_mg)
)
put(sb, "starbucks")

## 12. hollywood (movie_profit) -------------------------------------------------
d <- read.csv(raw("movie_profit.csv"))
d <- d[!is.na(d$mpaa_rating) & d$mpaa_rating != "", ]
rel_year <- as.numeric(format(as.Date(d$release_date, "%m/%d/%Y"), "%Y"))
dist <- as.character(d$distributor)
top_d <- names(sort(table(dist), decreasing = TRUE))[1:8]
hw <- data.frame(
  movie   = d$movie,
  genre   = fct(d$genre),
  rating  = fct(d$mpaa_rating),
  distributor = fct(ifelse(dist %in% top_d, dist, "Other")),
  year    = rel_year,
  budget  = d$production_budget / 1e6,
  domestic_gross  = d$domestic_gross / 1e6,
  worldwide_gross = d$worldwide_gross / 1e6
)
hw <- hw[!is.na(hw$year) & hw$year >= 1970 & hw$year <= 2018, ]
hw <- hw[hw$worldwide_gross > 0, ]   # zero gross = unreleased at scrape time
hw <- hw[!duplicated(hw), ]
put(hw, "hollywood")

## 13. countries (OWID CO2 + ISO regions) --------------------------------------
d <- read.csv(raw("owid_co2.csv"))
d <- d[d$year == 2018 & d$iso_code != "" & !grepl("^OWID", d$iso_code), ]
iso <- read.csv(raw("iso_regions.csv"), check.names = FALSE)
m <- merge(d, iso[, c("alpha-3", "region", "sub-region")],
           by.x = "iso_code", by.y = "alpha-3")
m$region[m$country == "Taiwan"] <- "Asia"          # blank in ISO source
m[["sub-region"]][m$country == "Taiwan"] <- "Eastern Asia"
gdp_pc <- m$gdp / m$population
inc <- cut(gdp_pc, c(0, 5000, 20000, Inf),
           labels = c("Low", "Middle", "High"))
cn <- data.frame(
  country    = m$country,
  region     = fct(m$region),
  sub_region = fct(m[["sub-region"]]),
  income_group = inc,
  population = m$population / 1e6,
  gdp_per_capita = round(gdp_pc),
  co2_per_capita = m$co2_per_capita,
  energy_per_capita = m$energy_per_capita
)
cn <- cn[!is.na(cn$gdp_per_capita) & !is.na(cn$co2_per_capita), ]
cn$region <- droplevels(cn$region); cn$sub_region <- droplevels(cn$sub_region)
put(cn, "countries")

## 14. counties (CORGIS Census) -------------------------------------------------
d <- read.csv(raw("counties.csv"), check.names = FALSE)
ne <- c("Connecticut","Maine","Massachusetts","New Hampshire","Rhode Island","Vermont",
        "New Jersey","New York","Pennsylvania")
mw <- c("Illinois","Indiana","Michigan","Ohio","Wisconsin","Iowa","Kansas","Minnesota",
        "Missouri","Nebraska","North Dakota","South Dakota")
so <- c("Delaware","Florida","Georgia","Maryland","North Carolina","South Carolina",
        "Virginia","District of Columbia","West Virginia","Alabama","Kentucky",
        "Mississippi","Tennessee","Arkansas","Louisiana","Oklahoma","Texas")
st_name <- setNames(state.name, state.abb)
st_name["DC"] <- "District of Columbia"
sname <- st_name[as.character(d$State)]
region <- ifelse(sname %in% ne, "Northeast",
          ifelse(sname %in% mw, "Midwest",
          ifelse(sname %in% so, "South", "West")))
ct <- data.frame(
  county = d$County,
  state  = fct(d$State),
  region = fct(region),
  metro_size = cut(d[["Population.2020 Population"]],
                   c(0, 25000, 250000, Inf),
                   labels = c("Small (<25k)", "Medium (25k-250k)", "Large (>250k)")),
  population   = d[["Population.2020 Population"]],
  median_income = d[["Income.Median Houseold Income"]],
  pct_bachelors = d[["Education.Bachelor's Degree or Higher"]],
  pct_hs        = d[["Education.High School or Higher"]],
  homeownership = d[["Housing.Homeownership Rate"]],
  median_home_value = d[["Housing.Median Value of Owner-Occupied Units"]],
  commute_time  = d[["Miscellaneous.Mean Travel Time to Work"]],
  pop_density   = d[["Population.Population per Square Mile"]]
)
num_cols <- sapply(ct, is.numeric)
ct[num_cols] <- lapply(ct[num_cols], function(x) { x[x == -1] <- NA; x })  # CORGIS codes missing as -1
ct <- ct[!is.na(ct$median_income) & ct$median_income > 0 & ct$population > 0, ]
put(ct, "counties")

## 15. marathon (Boston 2014) ---------------------------------------------------
d <- read.csv(raw("marathon.csv"))
d <- d[!is.na(d$official) & !is.na(d$age) & d$gender %in% c("M", "F"), ]
d <- d[sample(nrow(d), 2500), ]
ag <- cut(d$age, c(0, 34, 44, 54, 64, Inf),
          labels = c("18-34", "35-44", "45-54", "55-64", "65+"))
ma <- data.frame(
  gender    = fct(ifelse(d$gender == "F", "Female", "Male")),
  country   = fct(d$country),
  age_group = ag,
  age       = d$age,
  finish_time = round(d$official, 1),
  half_split  = round(num(d$half), 1),
  pace        = round(d$pace, 2),
  overall_place = d$overall
)
put(ma, "marathon")

## 16. billionaires (CORGIS, 2014 list) -----------------------------------------
d <- read.csv(raw("billionaires.csv"), check.names = FALSE)
d <- d[d$year == 2014, ]
age <- d[["demographics.age"]]; age[age <= 0] <- NA
found <- d[["company.founded"]]; found[found <= 0] <- NA
gen <- d[["demographics.gender"]]; gen[gen == ""] <- NA
inherited <- fct(ifelse(d[["wealth.how.inherited"]] == "not inherited",
                        "Self-made", "Inherited"))
ind <- as.character(d[["wealth.how.industry"]]); ind[ind %in% c("0", "")] <- "Other"
bi <- data.frame(
  name      = d$name,
  gender    = fct(gen),
  region    = fct(d[["location.region"]]),
  industry  = fct(ind),
  wealth_source = inherited,
  net_worth = d[["wealth.worth in billions"]],
  age       = age,
  company_founded = found,
  rank      = d$rank
)
put(bi, "billionaires")

## 17. video_games --------------------------------------------------------------
d <- read.csv(raw("vgsales.csv"))
d <- d[d$Year != "N/A", ]
d$Year <- as.numeric(as.character(d$Year))
d <- d[!is.na(d$Year) & d$Year <= 2016, ]
d <- d[sample(nrow(d), 2500), ]
pub <- as.character(d$Publisher)
top_p <- names(sort(table(pub), decreasing = TRUE))[1:12]
vg <- data.frame(
  game     = d$Name,
  platform = fct(d$Platform),
  genre    = fct(d$Genre),
  publisher = fct(ifelse(pub %in% top_p, pub, "Other")),
  year     = d$Year,
  sales_na = d$NA_Sales,
  sales_eu = d$EU_Sales,
  sales_japan  = d$JP_Sales,
  sales_global = d$Global_Sales
)
put(vg, "video_games")

## 18. superbowl_ads -------------------------------------------------------------
d <- read.csv(raw("superbowl.csv"))
yn <- function(x) fct(ifelse(x == "True" | x == "TRUE" | x == TRUE, "Yes", "No"))
sa <- data.frame(
  brand   = fct(d$brand),
  funny   = yn(d$funny),
  patriotic = yn(d$patriotic),
  celebrity = yn(d$celebrity),
  animals   = yn(d$animals),
  uses_danger = yn(d$danger),
  year    = d$year,
  views   = d$view_count,
  likes   = d$like_count,
  comments = d$comment_count
)
sa <- sa[!is.na(sa$views), ]
sa <- sa[!duplicated(sa), ]
put(sa, "superbowl_ads")

## 19. coasters ------------------------------------------------------------------
d <- read.csv(raw("coasters.csv"))
for (cn in c("speed", "height", "length"))
  d[[cn]][d[[cn]] == 0] <- NA   # physically impossible; source codes unknown as 0
d$height[d$height > 150] <- NA  # data-entry errors (902 m); tallest real coaster is 139 m
d <- d[!is.na(d$speed) & !is.na(d$height) & !is.na(d$length), ]
status <- sub("^status\\.", "", as.character(d$status))
status <- ifelse(status == "operating", "Operating",
          ifelse(grepl("^closed", status), "Closed", "Other"))
seat <- as.character(d$seating_type)
top_s <- names(sort(table(seat), decreasing = TRUE))[1:5]
rc <- data.frame(
  name     = d$name,
  park     = d$park,
  material = fct(d$material_type),
  seating  = fct(ifelse(seat %in% top_s, seat, "Other")),
  status   = fct(status),
  speed    = d$speed,
  height   = d$height,
  length   = d$length,
  inversions = d$num_inversions
)
rc <- rc[rc$material %in% c("Steel", "Wooden", "Hybrid"), ]
rc$material <- droplevels(rc$material)
rc <- rc[!duplicated(rc), ]
put(rc, "coasters")

## 20. happiness (WHR 2023 + ISO regions) ----------------------------------------
d <- read.csv(raw("happiness.csv"), check.names = FALSE, fileEncoding = "UTF-8-BOM")
iso <- read.csv(raw("iso_regions.csv"), check.names = FALSE)
m <- merge(d, iso[, c("alpha-3", "region", "sub-region")],
           by.x = "iso alpha", by.y = "alpha-3", all.x = TRUE)
m$region[m[["Country name"]] == "Taiwan Province of China"] <- "Asia"
m[["sub-region"]][m[["Country name"]] == "Taiwan Province of China"] <- "Eastern Asia"
m$region[m$region == ""] <- NA
m[["sub-region"]][m[["sub-region"]] == ""] <- NA
hp <- data.frame(
  country    = m[["Country name"]],
  whr_region = fct(m[["Regional indicator"]]),
  continent  = fct(m$region),
  sub_region = fct(m[["sub-region"]]),
  happiness  = m[["Happiness score"]],
  log_gdp    = m[["Logged GDP per capita"]],
  social_support  = m[["Social support"]],
  life_expectancy = m[["Healthy life expectancy"]],
  freedom    = m[["Freedom to make life choices"]],
  generosity = m$Generosity
)
hp <- hp[!is.na(hp$happiness), ]
put(hp, "happiness")

cat("\nDone.\n")

## 21. volcanoes -----------------------------------------------------------------
d <- read.csv(raw("volcano.csv"))
# last_eruption_year is character with "Unknown": the pseudo-quantitative fix
d$last_eruption_year[d$last_eruption_year == "Unknown"] <- NA
d$last_eruption_year <- as.numeric(d$last_eruption_year)
# normalize type: strip (es)/(s)/? suffixes, keep top 6 + Other
ty <- gsub("\\((es|s)\\)|\\?", "", d$primary_volcano_type)
ty <- trimws(ty)
top_t <- names(sort(table(ty), decreasing = TRUE))[1:6]
tec <- sub(" /.*", "", d$tectonic_settings)
tec[tec == "Unknown"] <- NA
vo <- data.frame(
  volcano   = d$volcano_name,
  country   = fct(d$country),
  region    = fct(d$region),
  type      = fct(ifelse(ty %in% top_t, ty, "Other")),
  tectonic_setting = fct(tec),
  evidence  = fct(d$evidence_category),
  primary_rock = fct(sub(" /.*", "", d$major_rock_1)),
  elevation = d$elevation,
  last_eruption = d$last_eruption_year,
  latitude  = d$latitude,
  longitude = d$longitude,
  pop_10km  = d$population_within_10_km,
  pop_30km  = d$population_within_30_km
)
put(vo, "volcanoes")

## 22. wind_projects (one row per project: turbines within a farm are identical) --
d <- read.csv(raw("wind.csv"))
for (cn in c("t_cap", "t_hh", "t_rd", "t_ttlh", "p_year", "p_cap", "p_tnum"))
  d[[cn]][d[[cn]] == -9999] <- NA          # USWTDB codes missing as -9999
d <- d[!is.na(d$t_cap) & !is.na(d$t_hh) & !is.na(d$t_rd) & !is.na(d$p_year) &
       !is.na(d$p_tnum) & !is.na(d$p_cap), ]
d <- d[d$t_state %in% c(state.abb, "DC"), ]  # drop territories (GU, PR)
d <- d[!duplicated(d$p_name), ]              # one row per project
ne <- c("CT","ME","MA","NH","RI","VT","NJ","NY","PA")
mw <- c("IL","IN","MI","OH","WI","IA","KS","MN","MO","NE","ND","SD")
so <- c("DE","FL","GA","MD","NC","SC","VA","DC","WV","AL","KY","MS","TN","AR","LA","OK","TX")
reg <- ifelse(d$t_state %in% ne, "Northeast",
       ifelse(d$t_state %in% mw, "Midwest",
       ifelse(d$t_state %in% so, "South", "West")))
manu <- as.character(d$t_manu)
top_m <- names(sort(table(manu[manu != "missing"]), decreasing = TRUE))[1:6]
wt <- data.frame(
  project  = d$p_name,
  state    = fct(d$t_state),
  region   = fct(reg),
  manufacturer = fct(ifelse(manu %in% top_m, manu, "Other")),
  year     = d$p_year,
  n_turbines = d$p_tnum,
  project_capacity = d$p_cap,
  turbine_capacity = d$t_cap,
  hub_height = d$t_hh,
  rotor_diameter = d$t_rd
)
put(wt, "wind_projects")

## 23. house_2022 --------------------------------------------------------------------
d <- read.csv(raw("house.csv"))
d <- d[d$year == 2022 & d$stage == "GEN" & d$special == "FALSE", ]
d <- d[!(d$candidate %in% c("", "WRITEIN", "UNDERVOTES", "OVERVOTES", "BLANK")), ]
d$key <- paste(d$state, d$district, sep = "|")
# Fusion tickets (e.g., NY): one candidate on several party lines.
# Aggregate votes per candidate; party = the line with the most votes.
agg <- aggregate(candidatevotes ~ key + candidate, data = d, FUN = sum)
main_party <- d[order(d$key, d$candidate, -d$candidatevotes), ]
main_party <- main_party[!duplicated(paste(main_party$key, main_party$candidate)),
                         c("key", "candidate", "party")]
agg <- merge(agg, main_party, by = c("key", "candidate"))
tot <- aggregate(totalvotes ~ key, data = d, FUN = max)
rows <- lapply(split(agg, agg$key), function(g) {
  g <- g[order(-g$candidatevotes), ]
  winner_share <- g$candidatevotes[1] / tot$totalvotes[tot$key == g$key[1]] * 100
  runner_votes <- if (nrow(g) >= 2) g$candidatevotes[2] else 0
  margin <- (g$candidatevotes[1] - runner_votes) /
            tot$totalvotes[tot$key == g$key[1]] * 100
  data.frame(key = g$key[1], winner = g$candidate[1], party_raw = g$party[1],
             winner_votes = g$candidatevotes[1], winner_share = winner_share,
             margin = margin, n_candidates = nrow(g))
})
h <- do.call(rbind, rows)
h <- merge(h, tot, by = "key")
st <- sub("\\|.*", "", h$key); dist <- sub(".*\\|", "", h$key)
sname <- tools::toTitleCase(tolower(st))
sname[sname == "District of Columbia"] <- NA  # DC delegate not a voting seat; excluded below
ne <- c("Connecticut","Maine","Massachusetts","New Hampshire","Rhode Island","Vermont",
        "New Jersey","New York","Pennsylvania")
mw <- c("Illinois","Indiana","Michigan","Ohio","Wisconsin","Iowa","Kansas","Minnesota",
        "Missouri","Nebraska","North Dakota","South Dakota")
so <- c("Delaware","Florida","Georgia","Maryland","North Carolina","South Carolina",
        "Virginia","West Virginia","Alabama","Kentucky","Mississippi","Tennessee",
        "Arkansas","Louisiana","Oklahoma","Texas")
reg <- ifelse(sname %in% ne, "Northeast",
       ifelse(sname %in% mw, "Midwest",
       ifelse(sname %in% so, "South", "West")))
party <- ifelse(h$party_raw == "DEMOCRAT", "Democrat",
         ifelse(h$party_raw == "REPUBLICAN", "Republican", "Other"))
ho <- data.frame(
  state    = fct(sname),
  district = dist,
  region   = fct(reg),
  winner_party = fct(party),
  contested = fct(ifelse(h$n_candidates >= 2, "Yes", "No")),
  total_votes  = h$totalvotes,
  winner_share = round(h$winner_share, 1),
  margin       = round(h$margin, 1),
  n_candidates = h$n_candidates
)
ho <- ho[!is.na(ho$state), ]
put(ho, "house_2022")
cat("house rows (expect 435):", nrow(ho), "| party:", "\n")
print(table(ho$winner_party))


################################################################################
## Version 2.0.0: twenty datasets chosen for inference (sections 24-43)
## Extra package needed: haven (GSS labels only). Raw files, all saved in raw/:
##   gss_all.rda       https://raw.githubusercontent.com/kjhealy/gssr/master/data/gss_all.rda
##   pisa2022.rds      https://raw.githubusercontent.com/kevinwang09/learningtower/master/student_full_data/student_2022.rds
##   yrbss.csv, acs12.csv, births14.csv, loans_full_schema.csv, nswdemo.csv,
##   STAR.csv, licorice_gargle.csv, HELPrct.csv, big_word_club.csv, Hawks.csv
##                     https://raw.githubusercontent.com/vincentarelbundock/Rdatasets/master/csv/<package>/<name>.csv
##   pbp2024.csv.gz    https://github.com/nflverse/nflverse-data/releases/download/pbp/play_by_play_2024.csv.gz
##   GL2025.TXT        https://raw.githubusercontent.com/chadwickbureau/retrosheet/master/seasons/2025/GL2025.TXT
##   flights23.rda, weather23.rda, planes23.rda
##                     https://raw.githubusercontent.com/cran/nycflights23/master/data/<name>.rda
##   chess.csv, hotels.csv, tornados.csv, exped.csv (exped_tidy), peaks.csv (peaks_tidy), pumpkins.csv
##                     TidyTuesday archive: 2024-10-01, 2020-02-11, 2023-05-16, 2025-01-21, 2021-10-19
## Each sample is drawn with set.seed(260) immediately before sampling (take()).
## fct() is redefined here to treat blanks as NA and accept a level order.
################################################################################
mark_utf8 <- function(d) {
  for (cn in names(d)) {
    if (is.character(d[[cn]])) Encoding(d[[cn]]) <- "UTF-8"
    if (is.factor(d[[cn]])) Encoding(levels(d[[cn]])) <- "UTF-8"
  }
  d
}
put <- function(obj, name) {
  obj <- mark_utf8(obj); rownames(obj) <- NULL
  assign(name, obj)
  save(list = name, file = file.path(outdir, paste0(name, ".rda")), compress = "xz")
  cat(sprintf("%-22s %5d rows  %2d cols\n", name, nrow(obj), ncol(obj)))
}
fct <- function(x, levels = NULL) {
  x <- trimws(as.character(x)); x[x == ""] <- NA
  if (is.null(levels)) factor(x) else factor(x, levels = levels)
}
num <- function(x) suppressWarnings(as.numeric(gsub("[$,%]", "", as.character(x))))
lump <- function(x, n) {               # keep n most common levels, rest "Other"
  x <- as.character(x); top <- names(sort(table(x), decreasing = TRUE))[seq_len(n)]
  x[!is.na(x) & !(x %in% top)] <- "Other"; factor(x, levels = c(top, "Other"))
}
take <- function(d, n) { set.seed(260); if (nrow(d) > n) d[sort(sample(nrow(d), n)), ] else d }
yn <- function(x) factor(ifelse(x, "Yes", "No"), levels = c("No", "Yes"))

## 24. gss2024 (General Social Survey 2024: national probability sample) -------
suppressMessages(library(haven))
e <- new.env(); load(raw("gss_all.rda"), envir = e)
g <- e$gss_all[e$gss_all$year == 2024, ]; rm(e)
lab <- function(v) { x <- as.character(as_factor(zap_missing(g[[v]]))); x[x == ""] <- NA; x }
nm  <- function(v) as.numeric(zap_missing(zap_labels(g[[v]])))
pid <- nm("partyid")
party <- ifelse(pid %in% 0:1, "Democrat", ifelse(pid %in% 2:4, "Independent",
         ifelse(pid %in% 5:6, "Republican", ifelse(pid == 7, "Other party", NA))))
ws <- lab("wrkstat")
work <- ifelse(grepl("full", ws, TRUE), "Full time", ifelse(grepl("part", ws, TRUE), "Part time",
        ifelse(grepl("retired", ws, TRUE), "Retired", ifelse(grepl("school", ws, TRUE), "In school",
        ifelse(grepl("unempl", ws, TRUE), "Unemployed", ifelse(is.na(ws), NA, "Other"))))))
cap <- function(x) ifelse(is.na(x), NA, paste0(toupper(substring(x, 1, 1)), substring(x, 2)))
gs <- data.frame(
  sex        = fct(cap(lab("sex"))),
  age        = nm("age"),
  degree     = fct(cap(lab("degree"))),
  educ_years = nm("educ"),
  marital    = fct(cap(lab("marital"))),
  children   = nm("childs"),
  siblings   = nm("sibs"),
  region     = fct(cap(lab("region"))),
  race       = fct(cap(lab("race"))),
  work_status = fct(work, c("Full time","Part time","Unemployed","Retired","In school","Other")),
  hours_worked = nm("hrs1"),
  income     = round(nm("coninc") / 1000, 1),
  occ_prestige = nm("sei10"),
  tv_hours   = ifelse(nm("tvhours") > 20, NA, nm("tvhours")),   # 21-24 hrs/day implausible
  happy      = fct(cap(lab("happy"))),
  health     = fct(cap(lab("health"))),
  party      = fct(party, c("Democrat","Independent","Republican","Other party")),
  weight     = round(nm("wtssps"), 4)
)
gs$degree  <- factor(gs$degree, levels = intersect(c("Less than high school","High school",
               "Associate/junior college","Bachelor's","Graduate"), levels(gs$degree)))
gs$happy   <- factor(gs$happy,  levels = intersect(c("Not too happy","Pretty happy","Very happy"), levels(gs$happy)))
gs$health  <- factor(gs$health, levels = intersect(c("Poor","Fair","Good","Excellent"), levels(gs$health)))
gs$college_degree <- factor(ifelse(is.na(gs$degree), NA, ifelse(gs$degree %in% c("Bachelor's","Graduate"), "Yes", "No")), c("No","Yes"))
gs <- gs[, c(setdiff(names(gs), c("college_degree","weight")), "college_degree", "weight")]
gs <- gs[!is.na(gs$age) & !is.na(gs$sex), ]
put(gs, "gss2024")

## 25. pisa_usa (PISA 2022, U.S. students: two-stage probability sample) -------
p <- readRDS(raw("pisa2022.rds")); p <- as.data.frame(p[p$country == "USA", ])
isced <- c("ISCED 1"="Primary","ISCED 2"="Lower secondary","ISCED 3A"="Upper secondary",
           "ISCED 3B, C"="Upper secondary","ISCED 3"="Upper secondary")
me <- as.character(p$mother_educ); me2 <- isced[me]; me2[is.na(me2) & !is.na(me)] <- "Less than primary"
bk <- as.character(p$book)
books <- ifelse(bk %in% c("0","1-10"), "0-10", ifelse(bk %in% c("11-25","26-100"), "11-100",
         ifelse(is.na(bk), NA, "More than 100")))
pu <- data.frame(
  school_id   = fct(p$school_id),
  gender      = fct(cap(as.character(p$gender))),
  math        = round(p$math, 1),
  reading     = round(p$read, 1),
  science     = round(p$science, 1),
  escs        = round(p$escs, 3),
  books       = fct(books, c("0-10","11-100","More than 100")),
  own_room    = fct(cap(as.character(p$room))),
  computer    = fct(cap(as.character(p$computer))),
  internet    = fct(cap(as.character(p$internet))),
  tvs         = fct(as.character(p$television), c("0","1","2","3+")),
  cars        = fct(as.character(p$car), c("0","1","2","3+")),
  mother_educ = fct(me2, c("Less than primary","Primary","Lower secondary","Upper secondary")),
  weight      = round(p$stu_wgt, 3)
)
pu <- pu[!is.na(pu$math) & !is.na(pu$reading) & !is.na(pu$science), ]
put(pu, "pisa_usa")

## 26. yrbs (Youth Risk Behavior Survey 2013, via openintro::yrbss) -------------
d <- read.csv(raw("yrbss.csv"))
d <- d[!is.na(d$height) & !is.na(d$weight) & !is.na(d$age) & d$gender != "", ]
d <- take(d, 2000)
yr <- data.frame(
  age        = d$age,
  gender     = fct(cap(d$gender)),
  grade      = fct(ifelse(d$grade == "other", NA, d$grade), c("9","10","11","12")),
  hispanic   = fct(ifelse(d$hispanic == "hispanic", "Yes", ifelse(d$hispanic == "not", "No", NA)), c("No","Yes")),
  race       = fct(d$race),
  height_cm  = round(d$height * 100, 1),
  weight_kg  = round(d$weight, 1),
  bmi        = round(d$weight / d$height^2, 1),
  helmet     = fct(cap(d$helmet_12m), c("Did not ride","Never","Rarely","Sometimes","Most of time","Always")),
  texting_driving = fct(cap(d$text_while_driving_30d), c("Did not drive","0","1-2","3-5","6-9","10-19","20-29","30")),
  active_days   = d$physically_active_7d,
  strength_days = d$strength_training_7d,
  tv_hours   = fct(cap(d$hours_tv_per_school_day), c("Do not watch","<1","1","2","3","4","5+")),
  sleep_hours = fct(d$school_night_hours_sleep, c("<5","5","6","7","8","9","10+"))
)
put(yr, "yrbs")

## 27. acs2012 (American Community Survey 2012, via openintro::acs12) -----------
d <- read.csv(raw("acs12.csv")); d <- d[d$age >= 18, ]   # adults only: children have no income/work data
ac <- data.frame(
  age        = d$age,
  gender     = fct(cap(d$gender)),
  race       = fct(cap(d$race)),
  citizen    = fct(cap(d$citizen)),
  language   = fct(cap(d$lang)),
  married    = fct(cap(d$married)),
  education  = fct(cap(d$edu), c("Hs or lower","College","Grad")),
  disability = fct(cap(d$disability)),
  employment = fct(cap(d$employment)),
  income     = d$income,
  hours_worked = d$hrs_work,
  commute_min  = d$time_to_work
)
levels(ac$education) <- c("High school or lower","College","Graduate")
put(ac, "acs2012")

## 28. births2014 (random sample of 1,000 U.S. births, 2014; openintro::births14)
d <- read.csv(raw("births14.csv"))
bi <- data.frame(
  father_age = ifelse(d$fage > 75, NA, d$fage), mother_age = d$mage,   # one father aged 85: implausible
  mature     = fct(ifelse(d$mature == "mature mom", "35 or older", "Under 35")),
  weeks      = d$weeks,
  premature  = fct(cap(d$premie)),
  visits     = d$visits,
  weight_gained = d$gained,
  birth_weight  = d$weight,
  low_birth_weight = fct(ifelse(d$lowbirthweight == "low", "Low", "Not low"), c("Not low","Low")),
  sex        = fct(cap(d$sex)),
  smoker     = fct(ifelse(d$habit == "smoker", "Smoker", ifelse(d$habit == "nonsmoker", "Nonsmoker", NA)), c("Nonsmoker","Smoker")),
  marital    = fct(cap(d$marital)),
  white_mom  = fct(ifelse(d$whitemom == "white", "White", "Not white"))
)
put(bi, "births2014")

## 29. job_training (National Supported Work randomized experiment) ------------
d <- read.csv(raw("nswdemo.csv"))
jt <- data.frame(
  group     = fct(ifelse(d$trt == 1, "Training", "Control"), c("Control","Training")),
  age = d$age, educ_years = d$educ,
  race      = fct(ifelse(d$black == 1, "Black", ifelse(d$hisp == 1, "Hispanic", "Other"))),
  married   = fct(ifelse(d$marr == 1, "Yes", "No"), c("No","Yes")),
  hs_degree = fct(ifelse(d$nodeg == 1, "No", "Yes"), c("No","Yes")),
  earn_1975 = round(d$re75), earn_1978 = round(d$re78),
  earn_change = round(d$re78 - d$re75),
  employed_1978 = fct(ifelse(d$re78 > 0, "Yes", "No"), c("No","Yes"))
)
put(jt, "job_training")

## 30. class_size (Tennessee Project STAR randomized experiment, kindergarten) --
d <- read.csv(raw("STAR.csv")); d <- d[!is.na(d$stark) & d$stark != "", ]
by <- as.numeric(substr(d$birth, 1, 4)); bq <- as.numeric(substr(d$birth, 7, 7))
age_m <- round((1985 + 8/12 - (by + (bq - 1) * 0.25 + 0.125)) * 12)   # age in months, Sept 1985
eth <- ifelse(d$ethnicity == "cauc", "White", ifelse(d$ethnicity == "afam", "Black", ifelse(d$ethnicity == "", NA, "Other")))
cs <- data.frame(
  school_id  = fct(d$schoolidk),
  class_type = fct(d$stark, c("small","regular","regular+aide")),
  gender     = fct(cap(d$gender)),
  ethnicity  = fct(eth),
  free_lunch = fct(ifelse(d$lunchk == "free", "Yes", ifelse(d$lunchk == "non-free", "No", NA)), c("No","Yes")),
  school_type = fct(cap(d$schoolk)),
  teacher_degree = fct(ifelse(d$degreek == "bachelor", "Bachelor", ifelse(d$degreek == "", NA, "Graduate"))),
  teacher_experience = d$experiencek,
  age_months = ifelse(age_m < 55 | age_m > 85, NA, age_m),   # miscoded birth quarters
  read_k = d$readk, math_k = d$mathk, read_1 = d$read1, math_1 = d$math1
)
levels(cs$class_type) <- c("Small","Regular","Regular with aide")
put(cs, "class_size")

## 31. licorice_trial (randomized, double-blind trial) ---------------------------
d <- read.csv(raw("licorice_gargle.csv"))
lt <- data.frame(
  treatment   = fct(ifelse(d$treat == 1, "Licorice", "Sugar water"), c("Sugar water","Licorice")),
  gender      = fct(ifelse(d$preOp_gender == 0, "Male", "Female")),
  age = d$preOp_age, bmi = d$preOp_calcBMI,
  asa_class   = fct(c("I (healthy)","II (mild disease)","III (severe disease)")[d$preOp_asa]),
  smoking     = fct(c("Current","Past","Never")[d$preOp_smoking], c("Never","Past","Current")),
  surgery_size = fct(c("Small","Medium","Large")[d$intraOp_surgerySize], c("Small","Medium","Large")),
  sore_throat_30min = d$pacu30min_throatPain,
  sore_throat_90min = d$pacu90min_throatPain,
  sore_throat_4hr   = d$postOp4hour_throatPain,
  sore_throat_day1  = d$pod1am_throatPain,
  any_sore_throat_4hr = fct(ifelse(d$postOp4hour_throatPain > 0, "Yes", "No"), c("No","Yes")),
  cough_30min = fct(ifelse(d$pacu30min_cough > 0, "Yes", "No"), c("No","Yes"))
)
put(lt, "licorice_trial")

## 32. help_trial (HELP randomized clinical trial) ------------------------------
d <- read.csv(raw("HELPrct.csv"))
ht <- data.frame(
  treatment = fct(ifelse(d$treat == "yes", "HELP clinic", "Usual care"), c("Usual care","HELP clinic")),
  sex = fct(cap(d$sex)), age = d$age,
  race = fct(cap(d$racegrp)), substance = fct(cap(d$substance)),
  homeless = fct(cap(d$homeless)),
  linked_to_care = fct(ifelse(d$linkstatus == 1, "Yes", "No"), c("No","Yes")),
  depression = d$cesd, mental_health = d$mcs, physical_health = d$pcs,
  avg_drinks = d$i1, max_drinks = d$i2, hospitalizations = d$d1,
  social_support = d$pss_fr
)
put(ht, "help_trial")

## 33. word_club (Big Word Club school-randomized trial) -------------------------
d <- read.csv(raw("big_word_club.csv"))
pre <- ifelse(d$invalid_a1 %in% 1, NA, d$score_a1); post <- ifelse(d$invalid_a2 %in% 1, NA, d$score_a2)
wc <- data.frame(
  school_id = fct(d$school_id), teacher_id = fct(d$teacher_id),
  group     = fct(ifelse(d$treat == 1, "Big Word Club", "Control"), c("Control","Big Word Club")),
  gender    = fct(ifelse(d$female == 1, "Female", "Male")),
  grade     = fct(ifelse(d$kindergarten == 1, "Kindergarten", "Pre-K"), c("Pre-K","Kindergarten")),
  school_type = fct(ifelse(d$private_school == 1, "Private", "Public")),
  title1    = fct(ifelse(d$title1 == 1, "Yes", "No"), c("No","Yes")),
  esl       = fct(ifelse(d$esl_observed == 1, "Yes", "No"), c("No","Yes")),
  age_months = d$age_months,
  pct_free_lunch = d$free_reduced_lunch,
  score_pre = pre, score_post = post, gain = post - pre,
  ppvt = ifelse(d$invalid_ppvt %in% 1, NA, d$score_ppvt)
)
put(wc, "word_club")

## 34. field_goals (every NFL field goal attempt, 2024 season) -------------------
p <- read.csv(gzfile(raw("pbp2024.csv.gz")))
d <- p[!is.na(p$play_type) & p$play_type == "field_goal", ]; rm(p)
turf <- ifelse(trimws(d$surface) == "grass", "Grass", ifelse(trimws(d$surface) == "", NA, "Artificial turf"))
roof <- ifelse(d$roof == "outdoors", "Outdoors", ifelse(d$roof == "dome", "Dome", ifelse(d$roof == "closed", "Retractable (closed)", "Retractable (open)")))
fgd <- data.frame(
  week = d$week, season_type = fct(ifelse(d$season_type == "REG", "Regular", "Playoffs"), c("Regular","Playoffs")),
  team = fct(d$posteam), kicker = d$kicker_player_name,
  home_away = fct(cap(d$posteam_type)),
  quarter = fct(ifelse(d$qtr >= 5, "OT", d$qtr), c("1","2","3","4","OT")),
  distance = d$kick_distance,
  result = fct(cap(d$field_goal_result), c("Made","Missed","Blocked")),
  made = fct(ifelse(d$field_goal_result == "made", "Yes", "No"), c("No","Yes")),
  roof = fct(roof), surface = fct(turf),
  temperature = d$temp, wind_mph = d$wind,
  score_diff = d$score_differential,
  seconds_left = d$game_seconds_remaining
)
put(fgd, "field_goals")

## 35. mlb_games (every 2025 MLB regular-season game; Retrosheet) ----------------
d <- read.csv(raw("GL2025.TXT"), header = FALSE, stringsAsFactors = FALSE)
dt <- as.Date(as.character(d$V1), "%Y%m%d")
tm <- c(ANA="Angels",ARI="Diamondbacks",ATH="Athletics",OAK="Athletics",ATL="Braves",BAL="Orioles",BOS="Red Sox",CHA="White Sox",
        CHN="Cubs",CIN="Reds",CLE="Guardians",COL="Rockies",DET="Tigers",HOU="Astros",KCA="Royals",LAN="Dodgers",MIA="Marlins",
        MIL="Brewers",MIN="Twins",NYA="Yankees",NYN="Mets",PHI="Phillies",PIT="Pirates",SDN="Padres",SEA="Mariners",SFN="Giants",
        SLN="Cardinals",TBA="Rays",TEX="Rangers",TOR="Blue Jays",WAS="Nationals")
stopifnot(all(c(d$V4, d$V7) %in% names(tm)))
hr_v <- d$V26; hr_h <- d$V54
mg <- data.frame(
  date = dt, month = fct(months(dt), month.name[3:10][month.name[3:10] %in% months(dt)]),
  day_of_week = fct(d$V3, c("Mon","Tue","Wed","Thu","Fri","Sat","Sun")),
  home_team = fct(tm[d$V7]), visitor = fct(tm[d$V4]),
  league = fct(ifelse(d$V5 != d$V8, "Interleague", ifelse(d$V8 == "AL", "AL", "NL"))),
  time_of_day = fct(ifelse(d$V13 == "D", "Day", "Night")),
  attendance = ifelse(d$V18 > 0, d$V18, NA),
  duration_min = ifelse(d$V19 > 0, d$V19, NA),
  home_score = d$V11, visitor_score = d$V10, total_runs = d$V10 + d$V11,
  total_hits = d$V23 + d$V51, homers = hr_v + hr_h,
  strikeouts = d$V33 + d$V61, errors = d$V46 + d$V74,
  extra_innings = fct(ifelse(d$V12 > 54, "Yes", "No"), c("No","Yes")),
  home_win = fct(ifelse(d$V11 > d$V10, "Yes", "No"), c("No","Yes"))
)
put(mg, "mlb_games")

## 36. chess_games (random sample of Lichess online games) -----------------------
d <- read.csv(raw("chess.csv")); d <- d[!duplicated(d$game_id), ]
d <- d[!duplicated(d[, c("white_id","black_id","moves")]), ]
d <- take(d, 2000)
base <- num(sub("\\+.*", "", d$time_increment)); inc <- num(sub(".*\\+", "", d$time_increment))
speed <- cut(base + 40 * inc / 60, c(-Inf, 3, 8, 25, Inf), c("Bullet","Blitz","Rapid","Classical"))
cg <- data.frame(
  rated = fct(ifelse(d$rated %in% c("TRUE", TRUE), "Rated", "Casual")),
  time_control = droplevels(factor(speed, levels = c("Bullet","Blitz","Rapid","Classical"))),
  base_minutes = base, increment_sec = inc,
  turns = d$turns,
  white_rating = d$white_rating, black_rating = d$black_rating,
  rating_diff = d$white_rating - d$black_rating,
  winner = fct(cap(d$winner), c("White","Black","Draw")),
  victory_status = fct(c(mate="Checkmate", resign="Resignation", outoftime="Out of time", draw="Draw")[d$victory_status]),
  opening = lump(sub(":.*|\\|.*", "", trimws(d$opening_name)), 12),
  opening_moves = d$opening_ply
)
put(cg, "chess_games")

## 37. nyc_flights (random sample of 2023 NYC departures, with weather & plane)
e <- new.env(); load(raw("flights23.rda"), envir = e); load(raw("weather23.rda"), envir = e); load(raw("planes23.rda"), envir = e)
f <- as.data.frame(e$flights); f <- f[!is.na(f$dep_delay) & !is.na(f$arr_delay), ]
f <- take(f, 2000)
w <- as.data.frame(e$weather)[, c("origin","year","month","day","hour","temp","wind_speed","precip","visib")]
pl <- as.data.frame(e$planes)[, c("tailnum","year","seats")]; names(pl)[2] <- "plane_year"
f <- merge(f, w, by = c("origin","year","month","day","hour"), all.x = TRUE)
f <- merge(f, pl, by = "tailnum", all.x = TRUE)
f <- f[order(f$month, f$day, f$sched_dep_time), ]
season <- c("Winter","Winter","Spring","Spring","Spring","Summer","Summer","Summer","Fall","Fall","Fall","Winter")[f$month]
nf <- data.frame(
  month = fct(month.abb[f$month], month.abb), season = fct(season, c("Winter","Spring","Summer","Fall")),
  origin = fct(f$origin), carrier = lump(f$carrier, 8), dest = f$dest,
  dep_hour = f$hour, distance = f$distance, air_time = f$air_time,
  dep_delay = f$dep_delay, arr_delay = f$arr_delay,
  late_15 = fct(ifelse(f$arr_delay >= 15, "Yes", "No"), c("No","Yes")),
  temp = f$temp, wind_speed = round(f$wind_speed, 1), precip = f$precip, visib = f$visib,
  plane_year = f$plane_year, seats = f$seats
)
put(nf, "nyc_flights")

## 38. hotel_bookings (random sample of bookings at two Portuguese hotels) ------
d <- read.csv(raw("hotels.csv"))
d <- d[d$adr > 0 & d$adr < 1000 & (d$adults + d$children) > 0 & !is.na(d$children), ]
d <- d[!duplicated(d), ]
d <- take(d, 2000)
hb <- data.frame(
  hotel = fct(d$hotel), canceled = fct(ifelse(d$is_canceled == 1, "Yes", "No"), c("No","Yes")),
  arrival_year = d$arrival_date_year, arrival_month = fct(substr(d$arrival_date_month, 1, 3), month.abb),
  lead_time = d$lead_time,
  weekend_nights = d$stays_in_weekend_nights, week_nights = d$stays_in_week_nights,
  total_nights = d$stays_in_weekend_nights + d$stays_in_week_nights,
  adults = d$adults, children = fct(ifelse(d$children + d$babies > 0, "Yes", "No"), c("No","Yes")),
  meal = fct(c(BB="Bed & breakfast", HB="Half board", FB="Full board", SC="None", Undefined="None")[d$meal]),
  market_segment = lump(d$market_segment, 4),
  customer_type = fct(d$customer_type), deposit = fct(ifelse(d$deposit_type == "No Deposit", "No deposit", "Deposit"), c("No deposit","Deposit")),
  repeat_guest = fct(ifelse(d$is_repeated_guest == 1, "Yes", "No"), c("No","Yes")),
  daily_rate = round(d$adr, 2), special_requests = d$total_of_special_requests,
  booking_changes = d$booking_changes
)
put(hb, "hotel_bookings")

## 39. lending_club (random sample of Lending Club loans, 2018 Q1) ---------------
d <- read.csv(raw("loans_full_schema.csv"))
d <- d[d$application_type == "individual" & !is.na(d$debt_to_income), ]
d <- take(d, 2000)
pur <- d$loan_purpose; pur[!pur %in% c("debt_consolidation","credit_card","home_improvement")] <- "other"
lc <- data.frame(
  loan_amount = d$loan_amount, interest_rate = d$interest_rate,
  term = fct(paste(d$term, "months"), c("36 months","60 months")),
  grade = fct(ifelse(d$grade %in% c("E","F","G"), "E-G", d$grade), c("A","B","C","D","E-G")),
  purpose = fct(c(debt_consolidation="Debt consolidation", credit_card="Credit card",
                  home_improvement="Home improvement", other="Other")[pur]),
  homeownership = fct(cap(tolower(d$homeownership))),
  income_verified = fct(d$verified_income),
  annual_income = round(d$annual_income / 1000, 1),
  debt_to_income = d$debt_to_income,
  credit_lines = d$total_credit_lines,
  credit_inquiries = d$inquiries_last_12m,
  emp_length = d$emp_length,
  state = d$state
)
put(lc, "lending_club")

## 40. tornadoes (random sample of U.S. tornadoes, 2000-2022; NOAA SPC) ----------
d <- read.csv(raw("tornados.csv"))
d <- d[d$yr >= 2000 & ((d$ns == 1 & d$sn == 1) | (d$ns > 1 & d$sn == 0)), ]
d <- d[!is.na(d$mag), ]
d <- take(d, 2000)
reg <- c(CT="Northeast",ME="Northeast",MA="Northeast",NH="Northeast",RI="Northeast",VT="Northeast",NJ="Northeast",NY="Northeast",PA="Northeast",
         IL="Midwest",IN="Midwest",MI="Midwest",OH="Midwest",WI="Midwest",IA="Midwest",KS="Midwest",MN="Midwest",MO="Midwest",NE="Midwest",ND="Midwest",SD="Midwest",
         DE="South",FL="South",GA="South",MD="South",NC="South",SC="South",VA="South",DC="South",WV="South",AL="South",KY="South",MS="South",TN="South",AR="South",LA="South",OK="South",TX="South")
hr <- as.numeric(substr(d$time, 1, 2))
to <- data.frame(
  year = d$yr, month = fct(month.abb[d$mo], month.abb),
  season = fct(c("Winter","Winter","Spring","Spring","Spring","Summer","Summer","Summer","Fall","Fall","Fall","Winter")[d$mo], c("Winter","Spring","Summer","Fall")),
  state = d$st,
  region = fct(ifelse(d$st %in% names(reg), reg[d$st], "West"), c("Northeast","Midwest","South","West")),
  time_of_day = fct(ifelse(hr >= 6 & hr < 18, "Day (6am-6pm)", "Night (6pm-6am)")),
  magnitude = d$mag,
  ef_scale = fct(ifelse(d$mag >= 3, "EF3+", paste0("EF", d$mag)), c("EF0","EF1","EF2","EF3+")),
  length_miles = d$len, width_yards = d$wid,
  injuries = d$inj, fatalities = d$fat,
  multi_state = fct(ifelse(d$ns > 1, "Yes", "No"), c("No","Yes"))
)
put(to, "tornadoes")

## 41. himalaya (Himalayan expeditions 2020-2024, Himalayan Database) ---------
x <- read.csv(raw("exped.csv")); pk <- read.csv(raw("peaks.csv"))
x <- merge(x, pk[, c("PEAKID","PKNAME","HEIGHTM")], by = "PEAKID", all.x = TRUE)
x <- x[order(x$YEAR, x$EXPID), ]
z2na <- function(v) ifelse(v == 0, NA, v)
x$TOTDAYS[!is.na(x$SMTDAYS) & x$SMTDAYS > x$TOTDAYS & x$TOTDAYS > 0] <- 0   # inconsistent: becomes NA below
succ <- x$SUCCESS1 | x$SUCCESS2 | x$SUCCESS3 | x$SUCCESS4
hi <- data.frame(
  expedition_id = x$EXPID, year = x$YEAR,
  season = fct(ifelse(x$SEASON_FACTOR %in% c("Spring","Autumn"), x$SEASON_FACTOR, "Summer/Winter"), c("Spring","Autumn","Summer/Winter")),
  peak = x$PKNAME, everest = fct(ifelse(x$PKNAME == "Everest", "Yes", "No"), c("No","Yes")),
  peak_height = x$HEIGHTM,
  host = fct(ifelse(x$HOST_FACTOR == "Nepal", "Nepal", "China/India")),
  nation = lump(x$NATION, 5),
  members = z2na(x$TOTMEMBERS), hired_staff = x$TOTHIRED,
  total_days = z2na(x$TOTDAYS), days_to_summit = z2na(x$SMTDAYS),
  highpoint = z2na(x$HIGHPOINT),
  success = fct(ifelse(succ, "Yes", "No"), c("No","Yes")),
  oxygen = fct(ifelse(x$O2USED, "Yes", "No"), c("No","Yes")),
  commercial = fct(ifelse(x$COMRTE, "Yes", "No"), c("No","Yes")),
  any_deaths = fct(ifelse(x$MDEATHS + x$HDEATHS > 0, "Yes", "No"), c("No","Yes"))
)
put(hi, "himalaya")

## 42. hawks (hawks captured at Lake MacBride, Iowa, 1992-2003) ------------------
d <- read.csv(raw("Hawks.csv"))
d$Hallux[d$Hallux > 100] <- NA            # one value of 341.4 mm: misplaced decimal
hk <- data.frame(
  year = d$Year, month = fct(month.abb[d$Month], c("Sep","Oct","Nov")),
  species = fct(c(RT="Red-tailed", CH="Cooper's", SS="Sharp-shinned")[d$Species], c("Sharp-shinned","Cooper's","Red-tailed")),
  age = fct(ifelse(d$Age == "A", "Adult", "Immature"), c("Immature","Adult")),
  sex = fct(c(F="Female", M="Male")[d$Sex]),
  wing = d$Wing, weight = d$Weight, culmen = d$Culmen, hallux = d$Hallux, tail = d$Tail
)
hk <- hk[!is.na(hk$weight) & !is.na(hk$wing), ]
# Measurements impossible for the recorded species (robust z > 6 within species): rows with 2+ such
# values are probably species-coding errors and are dropped; single values are set to NA.
mv <- c("wing","weight","culmen","hallux","tail")
flag <- sapply(mv, function(v) ave(hk[[v]], hk$species, FUN = function(x) {
  m <- median(x, na.rm = TRUE); s <- mad(x, na.rm = TRUE); !is.na(x) & abs(x - m) / s > 6 }) == 1)
hk <- hk[rowSums(flag) < 2, ]; flag <- flag[rowSums(flag) < 2, , drop = FALSE]
for (v in mv) hk[[v]][flag[, v]] <- NA
put(hk, "hawks")

## 43. pumpkins (giant pumpkin weigh-offs, 2013-2021; Great Pumpkin Commonwealth)
d <- read.csv(raw("pumpkins.csv"))
d <- d[substr(d$id, 6, 6) == "P", ]
d$weight <- num(d$weight_lbs); d$ott <- num(d$ott); d$est <- num(d$est_weight); d$pct <- num(d$pct_chart)
d$ott[d$ott == 0] <- NA; d$est[d$est == 0] <- NA
bad <- !is.na(d$ott) & d$ott > 550        # OTT tape over 550 in. is physically implausible (record pumpkins ~ 500 in.)
d$ott[bad] <- NA; d$est[bad] <- NA
d <- d[!is.na(d$weight) & !is.na(d$ott) & !is.na(d$est), ]
bad <- abs(d$weight - d$est) / d$est > 0.5   # chart estimate off by >50%: OTT measurement or entry error
d$ott[bad] <- NA; d$est[bad] <- NA
d <- d[!duplicated(d[, c("id","grower_name","weight_lbs","gpc_site")]), ]
d <- take(d, 2000)
ctry <- ifelse(d$country == "United States", "United States", ifelse(d$country == "Canada", "Canada",
        ifelse(d$country %in% c("Germany","Italy","Belgium","Austria","Netherlands","France","Switzerland","Spain",
        "Poland","Slovenia","United Kingdom","Denmark","Sweden","Finland","Czech Republic","Hungary","Portugal"), "Europe", "Other")))
pm <- data.frame(
  year = as.numeric(substr(d$id, 1, 4)),
  country = fct(ctry, c("United States","Canada","Europe","Other")),
  state = d$state_prov, site = d$gpc_site,
  weight_lbs = d$weight, ott = d$ott, est_weight = d$est,
  pct_vs_chart = round(100 * (d$weight - d$est) / d$est, 1),
  pollination = fct(ifelse(tolower(trimws(d$pollinator_father)) %in% c("self","sib","self/sib"), "Self",
                ifelse(tolower(trimws(d$pollinator_father)) %in% c("open","op","open pollinated"), "Open",
                ifelse(trimws(d$pollinator_father) %in% c("", "?", "unknown", "Unknown"), NA, "Hand cross"))), c("Open","Self","Hand cross")),
  vs_chart = fct(ifelse(is.na(d$est), NA, ifelse(d$weight > d$est, "Heavy", "Light")), c("Light","Heavy")),
  place = num(d$place)
)
put(pm, "pumpkins")
