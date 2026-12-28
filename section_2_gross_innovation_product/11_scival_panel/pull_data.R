# Publications of 95 institutions in Bulgaria, Croatia, Estonia, Latvia and Lithuania, 1996 to 2025
# Source      SciVal (Scopus), https://www.scival.com
# Result      scival_panel.xlsx
# SciVal needs a licence and cannot be pulled by a script, so its exports are kept in the folder "data"
# How each export was made
#   Entities   the 95 institutions of the file institutions.xlsx, years 1996 to 2025
#   Options    subject classification FORD, all publication types, data source Scopus
#   Metrics    Scholarly Output (output_), Publications in Journal Quartiles by SJR (q1_ to q4_),
#              International, National and Single authorship Collaboration in % (international_, national_, single_)
#   Fields     all subject areas (_all) and the six FORD fields, one export for each metric and field
#              (for all subject areas only Q1 is exported)
#   Exported on 24 December 2026, Scopus data of 13 December 2026, see the sheet "Export Details" of every file
# For a new pull the same exports are saved under the same names in "data" and the script is run again

# install.packages(c("readxl", "tidyr", "writexl"))
library(readxl)
library(tidyr)
library(writexl)

# Set the working directory to the folder with this script
# setwd("C:/.../11_scival_panel")

files <- list.files("data", pattern = "^[^~].*\\.xlsx$")

# List of institutions with country and type, repeated for every year
panel <- read_excel("institutions.xlsx")
panel <- merge(panel, data.frame(year = 1996:2025))

for (f in files) {

  # the years are in the second row, "-" means no papers
  x <- read_excel(paste0("data/", f), sheet = "Data", skip = 1, col_types = "text", na = c("", "-"))

  # column 1 is the institution, columns 4 to 33 are the years 1996 to 2025
  x <- x[, c(1, 4:33)]
  names(x)[1] <- "institution"
  x$institution <- gsub("\u00a0", " ", x$institution)

  # from one column per year to one row per year
  x <- pivot_longer(x, -institution, names_to = "year", values_to = "value")
  x$year <- as.numeric(x$year)
  x$value <- as.numeric(x$value)
  names(x)[3] <- gsub(".xlsx", "", f)

  panel <- merge(panel, x, by = c("institution", "year"), all.x = TRUE)
}

# No papers in a journal with a quartile is zero papers in Q1, Q2, Q3 and Q4
q <- grep("^q", names(panel))
panel[q][is.na(panel[q])] <- 0

panel <- panel[order(panel$country, panel$institution, panel$year), ]

dim(panel)
table(panel$country) / 30
summary(panel)

write_xlsx(panel, "scival_panel.xlsx", format_headers = FALSE)
