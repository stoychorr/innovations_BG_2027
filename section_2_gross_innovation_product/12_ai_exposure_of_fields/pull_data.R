# Exposure of the fields to language models
# Source      Kusumegi et al. (2025), Science, https://doi.org/10.1126/science.adw3000
#             The version of the authors is open, https://arxiv.org/abs/2601.13187
#             Kousha and Thelwall (2025), https://arxiv.org/abs/2509.09596
# Result      ai_exposure_of_fields.xlsx
# There is no table to download, so the two papers are pulled, the lines with the numbers are printed
# and the numbers are written down below as they stand there
# Set the working directory to this folder before running

# install.packages(c("pdftools", "writexl"))
library(pdftools)
library(writexl)

# 1. the papers
download.file("https://arxiv.org/pdf/2601.13187", "kusumegi_2025.pdf", mode = "wb")
download.file("https://arxiv.org/pdf/2509.09596", "kousha_thelwall_2025.pdf", mode = "wb")

# 2. the lines with the numbers
text <- unlist(strsplit(pdf_text("kusumegi_2025.pdf"), "\n"))
grep("36\\.2%|52\\.9%|59\\.8%", text, value = TRUE)

text <- unlist(strsplit(pdf_text("kousha_thelwall_2025.pdf"), "\n"))
grep("(delve|underscore).*%", text, value = TRUE, ignore.case = TRUE)

# 3. sheet "data", the fields of the panel
# gain              rise in output after adoption, arXiv 36.2%, bioRxiv 52.9%, SSRN 59.8%
# text_fields       1 for the fields with the highest share of papers with the word delve in 2024
# technical_fields  1 for the fields in which the use of these words has grown fastest from 2022 to 2024
data <- data.frame(
  field            = c("natural", "engineering", "medical", "agricultural", "social", "humanities"),
  archive          = c("arXiv", "arXiv", "bioRxiv", "bioRxiv", "SSRN", "SSRN"),
  gain             = c(0.362, 0.362, 0.529, 0.529, 0.598, 0.598),
  text_fields      = c(0, 0, 0, 0, 1, 1),
  technical_fields = c(1, 1, 0, 0, 0, 0))

# sheet "words", percent of Scopus papers in which the word is found
words <- data.frame(
  word    = c("delve", "underscore", "delve", "delve", "delve", "delve", "delve", "delve", "underscore", "underscore", "underscore", "underscore"),
  subject = c("All of Scopus", "All of Scopus", "Arts and Humanities", "Business", "Social Sciences", "Mathematics",
              "Physics and Astronomy", "Dentistry", "Environmental Science", "Dentistry", "Physics and Astronomy", "Mathematics"),
  percent_of_papers_2022 = c(0.07, 0.25, NA, NA, NA, 0.02, NA, NA, 0.26, NA, NA, NA),
  percent_of_papers_2024 = c(1.05, 2.87, 1.67, 1.67, 1.46, 0.72, 0.62, 0.25, 3.84, 1.83, 1.49, 1.26))

source <- data.frame(item = c("gain", "archive", "text_fields", "technical_fields", "sheet words", "retrieved"),
                     text = c("Rise in the output of authors after adopting a language model, by archive. Kusumegi et al. (2025), https://doi.org/10.1126/science.adw3000",
                              "arXiv is taken for natural sciences and engineering, bioRxiv for medical and agricultural sciences, SSRN for social sciences and humanities",
                              "1 for the fields with the highest share of papers with the word delve in 2024. Kousha and Thelwall (2025), https://doi.org/10.48550/arXiv.2509.09596",
                              "1 for the fields in which the use of these words has grown fastest from 2022 to 2024, same source",
                              "Percent of Scopus papers in which the word is found, same source", as.character(Sys.Date())))

data
words
write_xlsx(list(data = data, words = words, source = source), "ai_exposure_of_fields.xlsx")
