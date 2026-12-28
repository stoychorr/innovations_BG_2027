# AI publications in the EU, 2018 to 2020 and 2023 to 2025
# Source      OpenAlex, https://api.openalex.org/works
#             AI is the subfield 1702 (Artificial Intelligence) of the primary topic of a work
#             Full counting, a work is counted once for every country in it
# Result      ai_publications_countries.xlsx
# The database is updated all the time, so small changes are found when it is pulled again
# Set the working directory to this folder before running

# install.packages(c("jsonlite", "writexl"))
library(jsonlite)
library(writexl)

# OpenAlex can be asked a few questions a day without a key. With a free key from openalex.org more are allowed
# The key is not written in the script, it is set once in the console with Sys.setenv(OPENALEX_KEY = "...")
key <- Sys.getenv("OPENALEX_KEY")
if (key != "") key <- paste0("&api_key=", key)

works <- "https://api.openalex.org/works?group_by=institutions.country_code&filter="
ai_1820  <- fromJSON(paste0(works, "primary_topic.subfield.id:1702,publication_year:2018-2020", key))
ai_2325  <- fromJSON(paste0(works, "primary_topic.subfield.id:1702,publication_year:2023-2025", key))
all_2325 <- fromJSON(paste0(works, "publication_year:2023-2025", key))

# the world
ai_1820$meta$count
ai_2325$meta$count
all_2325$meta$count

# the 27 countries, the code is at the end of the key of every group
data <- data.frame(
  code = c("AT", "BE", "BG", "HR", "CY", "CZ", "DK", "EE", "FI", "FR", "DE", "GR", "HU", "IE", "IT", "LV", "LT", "LU",
           "MT", "NL", "PL", "PT", "RO", "SK", "SI", "ES", "SE"),
  country = c("Austria", "Belgium", "Bulgaria", "Croatia", "Cyprus", "Czechia", "Denmark", "Estonia", "Finland", "France",
              "Germany", "Greece", "Hungary", "Ireland", "Italy", "Latvia", "Lithuania", "Luxembourg", "Malta",
              "Netherlands", "Poland", "Portugal", "Romania", "Slovakia", "Slovenia", "Spain", "Sweden"))
data$ai_2018_2020  <- ai_1820$group_by$count[match(data$code, basename(ai_1820$group_by$key))]
data$ai_2023_2025  <- ai_2325$group_by$count[match(data$code, basename(ai_2325$group_by$key))]
data$all_2023_2025 <- all_2325$group_by$count[match(data$code, basename(all_2325$group_by$key))]
data$code[data$code == "GR"] <- "EL"

source <- data.frame(item = c("source", "link", "filter", "world", "note", "retrieved"),
                     text = c("OpenAlex", "https://api.openalex.org/works", "primary_topic.subfield.id 1702, Artificial Intelligence",
                              paste(ai_1820$meta$count, "AI works in 2018 to 2020,", ai_2325$meta$count, "in 2023 to 2025,",
                                    all_2325$meta$count, "works in all in 2023 to 2025"),
                              "Full counting, a work is counted once for every country in it", as.character(Sys.Date())))

data
write_xlsx(list(data = data, source = source), "ai_publications_countries.xlsx")
