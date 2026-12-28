# AI publications by institution, Bulgaria, 2021 to 2025
# Source      OpenAlex, https://api.openalex.org/works
#             AI is the subfield 1702 (Artificial Intelligence) of the primary topic of a work
#             The grouping by lineage is used, so the institutes are counted with the Academy as well
# Result      ai_publications_by_institution.xlsx
# The database is updated all the time, so small changes are found when it is pulled again
# Set the working directory to this folder before running

# install.packages(c("jsonlite", "writexl"))
library(jsonlite)
library(writexl)

# OpenAlex can be asked a few questions a day without a key. With a free key from openalex.org more are allowed
# The key is not written in the script, it is set once in the console with Sys.setenv(OPENALEX_KEY = "...")
key <- Sys.getenv("OPENALEX_KEY")
if (key != "") key <- paste0("&api_key=", key)

address <- paste0("https://api.openalex.org/works?group_by=authorships.institutions.lineage",
                  "&filter=primary_topic.subfield.id:1702,institutions.country_code:bg,publication_year:2021-2025")
x <- fromJSON(paste0(address, key))
x$meta$count

# foreign partners are in the list too, so the institutions in Bulgaria are pulled and only they are kept
institutions <- "https://api.openalex.org/institutions?filter=country_code:bg&select=id,display_name&per-page=200&page="
page1 <- fromJSON(paste0(institutions, 1, key))$results
page2 <- fromJSON(paste0(institutions, 2, key))$results
bulgarian <- rbind(page1, page2)

data <- data.frame(institution = x$group_by$key_display_name, ai_publications = x$group_by$count)
data <- data[x$group_by$key %in% bulgarian$id, ]
data <- subset(data, ai_publications >= 9)

# INSAIT is not in the list under its own name
grep("INSAIT", bulgarian$display_name, value = TRUE)

source <- data.frame(item = c("source", "link", "note", "retrieved"),
                     text = c("OpenAlex", address, "Institutions with at least 9 works. A work with several institutions is counted once for each, and the works of the institutes are also in the total of the Academy. No entry is found for INSAIT", as.character(Sys.Date())))

data
write_xlsx(list(data = data, source = source), "ai_publications_by_institution.xlsx")
