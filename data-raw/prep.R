# math260projdata: build all 23 datasets from raw downloads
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
