# ETO Country AI Activity Metrics, nine csv files merged into one Excel file
# Source   Emerging Technology Observatory, https://doi.org/10.5281/zenodo.13984221
# The script is placed in the folder with the csv files and that folder is set as the working directory

# install.packages("writexl")
library(writexl)


# 1. The csv files are read

articles     <- read.csv("publications_yearly_articles.csv",  encoding = "UTF-8")
citations    <- read.csv("publications_yearly_citations.csv", encoding = "UTF-8")
applications <- read.csv("patents_yearly_applications.csv",   encoding = "UTF-8")
granted      <- read.csv("patents_yearly_granted.csv",        encoding = "UTF-8")
disclosed    <- read.csv("companies_yearly_disclosed.csv",    encoding = "UTF-8")
estimated    <- read.csv("companies_yearly_estimated.csv",    encoding = "UTF-8")

publications_summary <- read.csv("publications_summary.csv", encoding = "UTF-8")
patents_summary      <- read.csv("patents_summary.csv",      encoding = "UTF-8")
companies_summary    <- read.csv("companies_summary.csv",    encoding = "UTF-8")


# 2. The column "complete" is renamed, since it differs between applications and granted patents
#    TRUE is given to the years that are treated as complete by ETO

names(articles)[names(articles) == "complete"]         <- "articles_complete"
names(applications)[names(applications) == "complete"] <- "applications_complete"
names(granted)[names(granted) == "complete"]           <- "granted_complete"
names(disclosed)[names(disclosed) == "complete"]       <- "disclosed_complete"
names(estimated)[names(estimated) == "complete"]       <- "estimated_complete"


# 3. The yearly files are merged by country, field and year

publications_yearly <- merge(articles, citations,   by = c("country", "field", "year"), all = TRUE)
patents_yearly      <- merge(applications, granted, by = c("country", "field", "year"), all = TRUE)
companies_yearly    <- merge(disclosed, estimated,  by = c("country", "field", "year"), all = TRUE)


# 4. The patent fields are written differently in the summary file and are brought to the names of the yearly files

patents_summary$field <- gsub("_", " ", patents_summary$field)
patents_summary$field[patents_summary$field == "Agricultural"]                 <- "Agriculture"
patents_summary$field[patents_summary$field == "Bio Inspired Computing"]       <- "Bio-Inspired Computing"
patents_summary$field[patents_summary$field == "Control"]                      <- "Control Methods"
patents_summary$field[patents_summary$field == "Industrial and Manufacturing"] <- "Industry and Manufacturing"
patents_summary$field[patents_summary$field == "Language Processing"]          <- "Natural Language Processing"
patents_summary$field[patents_summary$field == "Logic Based Knowledge Systems"] <- "Logic-Based Knowledge Systems"
patents_summary$field[patents_summary$field == "Security  eg cybersecurity"]   <- "Security"


# 5. The rows are sorted

publications_summary <- publications_summary[order(publications_summary$country, publications_summary$field), ]
patents_summary      <- patents_summary[order(patents_summary$country, patents_summary$field), ]
companies_summary    <- companies_summary[order(companies_summary$country, companies_summary$field), ]


# 6. The origin of the data is described

source <- data.frame(
  item = c("source", "link", "publications", "patents", "companies", "complete", "empty cells"),
  text = c("Emerging Technology Observatory, Country AI Activity Metrics",
           "https://doi.org/10.5281/zenodo.13984221",
           "Number of AI articles with at least one author in the country, and their citations",
           "AI patent families by the country where the patent was first filed",
           "Private investment in AI companies with headquarters in the country, million US dollars",
           "TRUE is given to the years that are treated as complete by ETO",
           "No row was found for this country, field and year in one of the two merged files"))


# 7. Everything is saved in one Excel file

write_xlsx(list(publications_yearly  = publications_yearly,
                patents_yearly       = patents_yearly,
                companies_yearly     = companies_yearly,
                publications_summary = publications_summary,
                patents_summary      = patents_summary,
                companies_summary    = companies_summary,
                source               = source),
           "eto_ai_activity.xlsx")


# 8. The number of rows in each sheet is printed

c(publications_yearly  = nrow(publications_yearly),
  patents_yearly       = nrow(patents_yearly),
  companies_yearly     = nrow(companies_yearly),
  publications_summary = nrow(publications_summary),
  patents_summary      = nrow(patents_summary),
  companies_summary    = nrow(companies_summary))
