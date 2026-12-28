# Publications with any AI topic by discipline, Bulgaria, 2021 to 2025
# Source      OpenAlex, https://api.openalex.org/works
#             A wider definition is used here, any of the topics of the work is in the subfield 1702 (Artificial Intelligence)
# Result      ai_publications_by_discipline.xlsx
# The database is updated all the time, so small changes are found when it is pulled again
# Set the working directory to this folder before running

# install.packages(c("jsonlite", "writexl"))
library(jsonlite)
library(writexl)

# OpenAlex can be asked a few questions a day without a key. With a free key from openalex.org more are allowed
# The key is not written in the script, it is set once in the console with Sys.setenv(OPENALEX_KEY = "...")
key <- Sys.getenv("OPENALEX_KEY")
if (key != "") key <- paste0("&api_key=", key)

address <- paste0("https://api.openalex.org/works?group_by=primary_topic.field.id",
                  "&filter=topics.subfield.id:1702,institutions.country_code:bg,publication_year:2021-2025")
x <- fromJSON(paste0(address, key))
x$meta$count

data <- data.frame(discipline = x$group_by$key_display_name, ai_publications = x$group_by$count)

source <- data.frame(item = c("source", "link", "note", "retrieved"),
                     text = c("OpenAlex", address, "Any of the topics of the work is in the AI subfield, and the discipline is that of the primary topic", as.character(Sys.Date())))

data
write_xlsx(list(data = data, source = source), "ai_publications_by_discipline.xlsx")
