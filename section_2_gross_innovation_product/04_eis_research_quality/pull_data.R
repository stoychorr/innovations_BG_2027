# Co-publications and highly cited publications in the EU
# Source      European Innovation Scoreboard 2026, Annex C, indicators 1.2.1 and 1.2.2
# Result      eis_research_quality.xlsx
# The report is pulled, the lines of the annex are printed and the numbers are written down below
# The annex table is printed on two pages. The second page (Malta, Netherlands, Poland, Portugal,
# Romania, Sweden, Slovenia, Slovakia) is still to be typed in, its lines are printed in step 2
# Set the working directory to this folder before running

# install.packages(c("pdftools", "writexl"))
library(pdftools)
library(writexl)

# 1. the report
address <- "https://apre.it/wp-content/uploads/2026/07/european-innovation-scoreboard-2026.pdf"
download.file(address, "european_innovation_scoreboard_2026.pdf", mode = "wb")

# 2. the pages and the lines with the two indicators, and the line with the country codes
pages <- pdf_text("european_innovation_scoreboard_2026.pdf")
for (i in grep("1\\.2\\.1", pages)) {
  lines <- unlist(strsplit(pages[i], "\n"))
  cat("\nPage", i, "\n")
  print(grep("1\\.2\\.1|1\\.2\\.2|BG|MT", lines, value = TRUE))
}

# 3. the table, co-publications per million inhabitants and share in the 10% most cited (%)
data <- as.data.frame(rbind(
  c("EU", "EU-27",      1382.7, 9.4),
  c("AT", "Austria",    2468.1, 10.7),
  c("BE", "Belgium",    2378.7, 11.1),
  c("BG", "Bulgaria",   483.4,  3.1),
  c("CY", "Cyprus",     3478.2, 12.3),
  c("CZ", "Czechia",    1396.8, 5.7),
  c("DE", "Germany",    1272.0, 10.1),
  c("DK", "Denmark",    3884.0, 12.9),
  c("EE", "Estonia",    2183.2, 9.2),
  c("EL", "Greece",     1320.6, 9.7),
  c("ES", "Spain",      1279.2, 8.6),
  c("FI", "Finland",    2928.7, 12.6),
  c("FR", "France",     1025.5, 7.9),
  c("HR", "Croatia",    1144.5, 4.2),
  c("HU", "Hungary",    967.7,  6.4),
  c("IE", "Ireland",    2498.8, 11.7),
  c("IT", "Italy",      1284.7, 10.6),
  c("LT", "Lithuania",  1192.8, 6.0),
  c("LU", "Luxembourg", 3536.8, 12.8),
  c("LV", "Latvia",     937.4,  4.3),
  c("MT", "Malta",       NA, NA),
  c("NL", "Netherlands", NA, NA),
  c("PL", "Poland",      NA, NA),
  c("PT", "Portugal",    NA, NA),
  c("RO", "Romania",     NA, NA),
  c("SE", "Sweden",      NA, NA),
  c("SI", "Slovenia",    NA, NA),
  c("SK", "Slovakia",    NA, NA)))
names(data) <- c("code", "country", "international_copublications", "top10_cited")
data$international_copublications <- as.numeric(data$international_copublications)
data$top10_cited <- as.numeric(data$top10_cited)

source <- data.frame(item = c("source", "link", "file read", "international_copublications", "top10_cited", "note", "rank", "retrieved"),
                     text = c("European Commission, European Innovation Scoreboard 2026, Annex C, indicators 1.2.1 and 1.2.2",
                              "https://research-and-innovation.ec.europa.eu/statistics/performance-indicators/european-innovation-scoreboard_en",
                              address, "International scientific co-publications per million population",
                              "Publications among the 10% most cited worldwide, percent of all publications of the country",
                              "Malta, the Netherlands, Poland, Portugal, Romania, Slovenia, Slovakia and Sweden are still to be filled in from the second page of the annex table",
                              "In the EU-27 Bulgaria is 27th in the top 10% and 26th in co-publications, from the country profile",
                              as.character(Sys.Date())))

data
write_xlsx(list(data = data, source = source), "eis_research_quality.xlsx")
