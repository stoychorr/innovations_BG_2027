# Scopus documents by country, 1996 to 2025
# Source      SCImago Journal & Country Rank, https://www.scimagojr.com/countryrank.php
#             The yearly files of SCImago are collected in the package sjrdata,
#             https://github.com/ikashnitsky/sjrdata
# Result      scimago_publications.xlsx
# Set the working directory to this folder before running

# install.packages("writexl")
library(writexl)

# the file is saved and opened, the object in it is called sjr_countries
download.file("https://raw.githubusercontent.com/ikashnitsky/sjrdata/master/data/sjr_countries.rda", "sjr_countries.rda", mode = "wb")
load("sjr_countries.rda")

eu <- c("Austria", "Belgium", "Bulgaria", "Croatia", "Cyprus", "Czech Republic", "Denmark", "Estonia", "Finland",
        "France", "Germany", "Greece", "Hungary", "Ireland", "Italy", "Latvia", "Lithuania", "Luxembourg", "Malta",
        "Netherlands", "Poland", "Portugal", "Romania", "Slovakia", "Slovenia", "Spain", "Sweden")

data <- as.data.frame(sjr_countries)
data$country <- as.character(data$country)
data <- subset(data, country %in% eu)
data$country[data$country == "Czech Republic"] <- "Czechia"
data <- data[order(data$country, data$year), c("country", "year", "documents", "citable_documents", "citations", "citations_per_document")]

source <- data.frame(item = c("source", "link", "package", "documents", "citable_documents", "retrieved"),
                     text = c("SCImago Journal & Country Rank, country rankings 1996 to 2025, Scopus data",
                              "https://www.scimagojr.com/countryrank.php?region=EU-27",
                              "The yearly files are taken from https://github.com/ikashnitsky/sjrdata",
                              "All documents of the year", "Articles, reviews and conference papers", as.character(Sys.Date())))

# 27 countries in 30 years
table(table(data$country))
subset(data, country == "Bulgaria")
write_xlsx(list(data = data, source = source), "scimago_publications.xlsx")
