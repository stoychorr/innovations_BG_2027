# Contracts of the research universities under the National Recovery and Resilience Plan
# Source      Bulgarian National Science Fund, https://www.fni.bg/?q=node%2F1527 (nine contracts, end of 2022)
#             University of Ruse, https://www.uni-ruse.bg/nik/project (second procedure, April 2024)
# Result      research_university_contracts.xlsx
# The two pages are pulled and printed, and the names are written down as they are spelled in the SciVal panel
# Set the working directory to this folder before running

# install.packages(c("rvest", "writexl"))
library(rvest)
library(writexl)

fund <- "https://www.fni.bg/?q=node%2F1527"
ruse <- "https://www.uni-ruse.bg/nik/project"

# 1. the table of the Fund and the lines of the project in Ruse
html_table(read_html(fund))

text <- unlist(strsplit(html_text2(read_html(ruse)), "\n"))
grep("BG-RRP|2024|2026|12 000 000|12,000,000", text, value = TRUE)

# 2. the table, amounts in leva
data <- data.frame(
  institution  = c("Sofia University St. Kliment Ohridski", "Medical University Sofia", "Medical University of Varna",
                   "Medical University of Plovdiv", "Technical University of Sofia",
                   "University of Chemical Technology and Metallurgy Sofia", "University of Plovdiv \"Paisii Hilendarski\"",
                   "Trakia University", "Medical University of Pleven", "\"Angel Kanchev\" University of Ruse"),
  contract_bgn = c(44000000, 44000000, 28000000, 28000000, 27999999, 20000000, 20000000, 12000000, 11999941, 12000000),
  start        = c(rep("January 2023", 9), "April 2024"))

source <- data.frame(item = c("source", "link", "link for Ruse", "note", "retrieved"),
                     text = c("Bulgarian National Science Fund, contracts for a network of research universities, National Recovery and Resilience Plan",
                              fund, paste0(ruse, ", contract BG-RRP-2.013-0001-C01, 8 April 2024 to 30 June 2026"),
                              "The first nine contracts were signed at the end of 2022, and that of the University of Ruse was started in April 2024 under the second procedure. The names are written as in the SciVal panel",
                              as.character(Sys.Date())))

data
sum(data$contract_bgn)
write_xlsx(list(data = data, source = source), "research_university_contracts.xlsx")
