# AI publications by topic, Bulgaria, 2021 to 2025
# Source      OpenAlex, https://api.openalex.org/works
#             AI is the subfield 1702 (Artificial Intelligence) of the primary topic of a work
# Result      ai_publications_by_topic.xlsx
# The database is updated all the time, so small changes are found when it is pulled again
# Set the working directory to this folder before running

# install.packages(c("jsonlite", "writexl"))
library(jsonlite)
library(writexl)

# OpenAlex can be asked a few questions a day without a key. With a free key from openalex.org more are allowed
# The key is not written in the script, it is set once in the console with Sys.setenv(OPENALEX_KEY = "...")
key <- Sys.getenv("OPENALEX_KEY")
if (key != "") key <- paste0("&api_key=", key)

address <- paste0("https://api.openalex.org/works?group_by=primary_topic.id",
                  "&filter=primary_topic.subfield.id:1702,institutions.country_code:bg,publication_year:2021-2025")
x <- fromJSON(paste0(address, key))
x$meta$count

data <- data.frame(topic = x$group_by$key_display_name, ai_publications = x$group_by$count)

source <- data.frame(item = c("source", "link", "note", "retrieved"),
                     text = c("OpenAlex", address, "The primary topic of the work", as.character(Sys.Date())))

data
write_xlsx(list(data = data, source = source), "ai_publications_by_topic.xlsx")
