# The price of a paper in four rules
# Source      Council of Ministers, Decree 26 of 2019 (promotion, natural sciences)
#             Council of Ministers, Decree 226 of 2021 (status of research university)
#             National programme for publications, adopted in October 2021 and paid from 2022
#             Council of Ministers, Decree 231 of 5 November 2025 (new weights for the status)
# Result      points_for_a_paper.xlsx
# The four documents are pulled, the lines with the points are printed and the points are written down below
# Set the working directory to this folder before running

# install.packages(c("pdftools", "rvest", "writexl"))
library(pdftools)
library(rvest)
library(writexl)

promotion <- "https://www.mon.bg/nfs/2019/02/pms26_prvlk_zras_190219.pdf"
status    <- "https://www.mon.bg/nfs/2021/09/pms226_akt-spisak-izslvuch_080921.pdf"
programme <- "https://www.strategy.bg/files/strategic_doc/nnp9.pdf"
status25  <- "https://dv.parliament.bg/DVWeb/showMaterialDV.jsp?idMat=238709"

# 1. the documents
download.file(promotion, "decree_26_2019.pdf", mode = "wb")
download.file(status, "decree_226_2021.pdf", mode = "wb")
download.file(programme, "programme_publications_2021.pdf", mode = "wb")

# 2. the lines in which a quartile is named
for (f in c("decree_26_2019.pdf", "decree_226_2021.pdf", "programme_publications_2021.pdf")) {
  text <- unlist(strsplit(pdf_text(f), "\n"))
  cat("\n", f, "\n")
  print(grep("Q ?[1-4]|SJR", text, value = TRUE))
}
text <- unlist(strsplit(html_text2(read_html(status25)), "\n"))
grep("Q ?[1-4]", text, value = TRUE)

# 3. the table
data <- data.frame(
  paper                       = c("Q1", "Q2", "Q3", "Q4", "No quartile (SJR without impact factor)", "Other indexed publication"),
  promotion_2019              = c(25, 20, 15, 12, 10, 6),
  research_university_2021    = c(6, 4, 2, 1, 1, 1),
  publications_programme_2022 = c(6, 4, 2, 1, 0, 0),
  research_university_2025    = c(10, 6, 3, 1, 1, NA))

source <- data.frame(item = c("promotion_2019", "research_university_2021", "publications_programme_2022", "research_university_2025", "retrieved"),
                     text = c(paste("Points for a paper in the minimum national requirements, natural sciences (4.1 to 4.3, 4.5 and 4.6). Council of Ministers, Decree 26 of 2019,", promotion),
                              paste("Coefficient of a paper in the evaluation for the status of research university. Council of Ministers, Decree 226 of 12 July 2021,", status),
                              paste("Weight of a paper in the national programme for publications, by which additional pay for authors is financed.", programme),
                              paste("Coefficient after Decree 231 of 5 November 2025. In the row without a quartile the value for conference proceedings is given.", status25),
                              as.character(Sys.Date())))

data
write_xlsx(list(data = data, source = source), "points_for_a_paper.xlsx")
