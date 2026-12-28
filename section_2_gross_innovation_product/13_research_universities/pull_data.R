# The ten research universities in Bulgaria
# Source      Council of Ministers, list of July 2021 (seven universities) and addition of October 2022 (three)
#             as reported by Sega and Az-buki
# Result      research_universities.xlsx
# The two articles are pulled, the paragraphs with the names are printed and the names are written down
# below as they are spelled in the SciVal panel
# Set the working directory to this folder before running

# install.packages(c("rvest", "writexl"))
library(rvest)
library(writexl)

sega   <- "https://segabg.com/node/187932"
azbuki <- "https://newspaper.azbuki.bg/news/novini-2022/broj-43-2022/oshhe-tri-visshi-uchilishha-stavat-izsledovatelski/"

# 1. the paragraphs with the names
text <- html_text2(html_elements(read_html(sega), "p"))
grep("университет", text, value = TRUE)

text <- html_text2(html_elements(read_html(azbuki), "p"))
grep("университет", text, value = TRUE)

# 2. the table
data <- as.data.frame(rbind(
  c("Sofia University St. Kliment Ohridski",                  "July 2021",    sega),
  c("Medical University Sofia",                               "July 2021",    sega),
  c("Medical University of Varna",                            "July 2021",    sega),
  c("Medical University of Plovdiv",                          "July 2021",    sega),
  c("Technical University of Sofia",                          "July 2021",    sega),
  c("University of Chemical Technology and Metallurgy Sofia", "July 2021",    sega),
  c("University of Plovdiv \"Paisii Hilendarski\"",           "July 2021",    sega),
  c("Medical University of Pleven",                           "October 2022", azbuki),
  c("Trakia University",                                      "October 2022", azbuki),
  c("\"Angel Kanchev\" University of Ruse",                   "October 2022", azbuki)))
names(data) <- c("institution", "status_from", "link")

source <- data.frame(item = c("source", "note", "retrieved"),
                     text = c("List of the research universities, Council of Ministers, Decision 539 of 22 July 2021 and the addition of October 2022",
                              "The names are written as in the SciVal panel", as.character(Sys.Date())))

data
write_xlsx(list(data = data, source = source), "research_universities.xlsx")
