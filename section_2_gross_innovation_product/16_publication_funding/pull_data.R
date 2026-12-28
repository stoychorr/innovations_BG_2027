# Publication funding of the Bulgarian universities
# File        bulgarian_university_publication_funding.xlsx
#             The workbook was collected by hand from reports of the Ministry and of the universities,
#             and the page of every number is linked in its cell
# This script pulls the main documents into the folder "sources", prints the lines with the numbers
# and reads the tables that are used in the Rmd. The workbook itself is not changed
# Set the working directory to this folder before running

# install.packages(c("pdftools", "readxl"))
library(pdftools)
library(readxl)

# 1. the documents, and the numbers that are looked for in each of them
documents <- as.data.frame(rbind(
  c("programme_report_2025.pdf",   "10 454|10454|10 093|11 270|61", "https://www.mon.bg/nfs/2025/07/np-publikaczii_otchet_14072025.pdf"),
  c("ministry_science_2021.pdf",   "Q1|Scopus",                     "https://naukamon.eu/wp-content/uploads/2022/12/godishen-doklad-za-sastoyanieto-i-razvitieto-na-nauchnite-izsledvaniya-v-no-i-vu-prez-2021-g.-.pdf"),
  c("ministry_science_2022.pdf",   "Q1|Scopus",                     "https://www.mon.bg/nfs/2023/12/gd2022-13122023.pdf"),
  c("research_network_2024.pdf",   "14 250 593|8 817 342|848 554",  "https://mon.bg/nfs/2024/12/obobshten_mezhdinen_doklad_2023-2024_3012024-v0701.pdf"),
  c("gabrovo_2021.pdf",            "19 200",                        "https://www.tugab.bg/images/tu/oditi/Godishen-doklad-TU-Gabrovo-2021.pdf"),
  c("gabrovo_2022.pdf",            "21 076",                        "https://www.tugab.bg/images/tu/oditi/Godishen-doklad-TU-Gabrovo-2022.pdf"),
  c("gabrovo_2023.pdf",            "24 696",                        "https://www.tugab.bg/images/tu/oditi/Godishen-doklad_TU-Gabrovo_2023_c.pdf"),
  c("gabrovo_2024.pdf",            "58 450",                        "https://www.tugab.bg/images/tu/oditi/Godishen_doklad_TU_2024.pdf"),
  c("gabrovo_2025.pdf",            "70 937",                        "https://tugab.bg/images/tu/oditi/Godishen_doklad_TU_Gabrovo_2025_c.pdf"),
  c("medical_sofia_2023.pdf",      "1 010 475|517 150|493 326",     "https://www.mu-sofia.bg/wp-content/uploads/2024/04/Otchet-na-RR-upravlenie-23g-Var2.pdf")))
names(documents) <- c("file", "numbers", "address")

# 2. the documents are saved and the lines are printed
dir.create("sources", showWarnings = FALSE)
for (i in 1:nrow(documents)) {
  file <- paste0("sources/", documents$file[i])
  try(download.file(documents$address[i], file, mode = "wb"))
  cat("\n", documents$file[i], "\n")
  if (file.exists(file)) print(grep(documents$numbers[i], unlist(strsplit(pdf_text(file), "\n")), value = TRUE))
}
# The three stages of the programme are set in decrees of the Council of Ministers
# 2023, second stage, 3,782,616 leva, https://dv.parliament.bg/DVWeb/showMaterialDV.jsp?idMat=199439

# 3. the tables that are used in the Rmd
workbook <- "bulgarian_university_publication_funding.xlsx"
excel_sheets(workbook)
as.data.frame(read_excel(workbook, sheet = "National", range = "B8:F11"))
as.data.frame(read_excel(workbook, sheet = "Bonuses", range = "B8:G13"))
as.data.frame(read_excel(workbook, sheet = "Coverage", range = "B8:C37"))
