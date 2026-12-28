# Activity at the Bulgarian Patent Office
# Source      Innovation.bg 2024 and 2025, statements of the Office in the press
# Result      bulgarian_patent_office.xlsx
# There is no table to download, so the documents are pulled, the lines with the numbers are printed
# and the numbers are written down below as they stand there
# Set the working directory to this folder before running

# install.packages(c("pdftools", "rvest", "writexl"))
library(pdftools)
library(rvest)
library(writexl)

innovation_2025_en <- "https://arcfund.net/wp-content/uploads/2026/07/Innovation_2025_ENG_WEB.pdf"
innovation_2025_bg <- "https://arcfund.net/wp-content/uploads/2025/12/Innovation-BG-2025-WEB.pdf"
innovation_2024_bg <- "https://arcfund.net/wp-content/uploads/2024/12/Innovation_2024_BG_WEB_final.pdf"
chasa              <- "https://www.24chasa.bg/biznes/article/22811132"
nrd                <- "http://nrd.bg/24/24408816"

# 1. the documents
download.file(innovation_2025_en, "innovation_2025_en.pdf", mode = "wb")
download.file(innovation_2025_bg, "innovation_2025_bg.pdf", mode = "wb")
download.file(innovation_2024_bg, "innovation_2024_bg.pdf", mode = "wb")

# 2. the lines with the numbers
text <- unlist(strsplit(pdf_text("innovation_2025_en.pdf"), "\n"))
grep("187|20\\.1%|1,144|42\\.9|29\\.7|5\\.5%", text, value = TRUE)

text <- unlist(strsplit(pdf_text("innovation_2025_bg.pdf"), "\n"))
grep("20 патента|8 института|пет висши", text, value = TRUE)

text <- unlist(strsplit(pdf_text("innovation_2024_bg.pdf"), "\n"))
grep("114", text, value = TRUE)

text <- html_text2(html_elements(read_html(chasa), "p"))
grep("194|284|135|59", text, value = TRUE)

text <- html_text2(html_elements(read_html(nrd), "p"))
grep("76|37", text, value = TRUE)

# 3. the table
data <- as.data.frame(rbind(
  c("Patents issued to Bulgarian holders, yearly average",     "2018-2021", 187,  "number",  innovation_2025_en),
  c("Patents issued to Bulgarian holders",                     "2023",      114,  "number",  innovation_2024_bg),
  c("Patents issued to Bulgarian holders",                     "2024",      91,   "number",  innovation_2025_en),
  c("Patents issued to foreign holders",                       "2024",      1144, "number",  innovation_2025_en),
  c("Patents issued to the Bulgarian Academy of Sciences",     "2024",      20,   "number",  innovation_2025_bg),
  c("Institutes of the Academy with a patent",                 "2024",      8,    "number",  innovation_2025_bg),
  c("Universities with one patent each",                       "2024",      5,    "number",  innovation_2025_bg),
  c("Applications for inventions, all applicants",             "2025",      194,  "number",  chasa),
  c("Applications for utility models, all applicants",         "2025",      284,  "number",  chasa),
  c("Applications for inventions, January to March",           "2025",      37,   "number",  nrd),
  c("Applications for inventions, January to March",           "2026",      76,   "number",  nrd),
  c("Applications for inventions, January to early May",       "2025",      59,   "number",  chasa),
  c("Applications for inventions, January to early May",       "2026",      135,  "number",  chasa),
  c("Applications for utility models, January to early May",   "2025",      107,  "number",  chasa),
  c("Applications for utility models, January to early May, more than", "2026", 640,  "number",  chasa),
  c("Share of patents, business",                              "2011-2024", 42.9, "percent", innovation_2025_en),
  c("Share of patents, individuals",                           "2011-2024", 29.7, "percent", innovation_2025_en),
  c("Share of patents, higher education",                      "2011-2024", 5.5,  "percent", innovation_2025_en)))
names(data) <- c("indicator", "period", "value", "unit", "link")
data$value <- as.numeric(data$value)

source <- data.frame(item = c("source", "link", "note", "retrieved"),
                     text = c("Bulgarian Patent Office, through Innovation.bg 2024 and 2025 and through statements of the Office in the press",
                              "https://www.bpo.bg",
                              "The link of every number is given in its row. A yearly series by sector has to be requested from the Office",
                              as.character(Sys.Date())))

data
write_xlsx(list(data = data, source = source), "bulgarian_patent_office.xlsx")
