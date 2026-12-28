# Applications to the European Patent Office
# Source      Eurostat, table sdg_09_40
# Browser     https://ec.europa.eu/eurostat/databrowser/view/sdg_09_40/default/table?lang=en
# Result      epo_applications.xlsx
# Set the working directory to this folder before running

# install.packages(c("jsonlite", "writexl"))
library(jsonlite)
library(writexl)

address <- "https://ec.europa.eu/eurostat/api/dissemination/statistics/1.0/data/sdg_09_40?format=JSON&lang=en"

# the 27 countries and the EU
countries <- c(AT = "Austria", BE = "Belgium", BG = "Bulgaria", CY = "Cyprus", CZ = "Czechia", DE = "Germany",
               DK = "Denmark", EE = "Estonia", EL = "Greece", ES = "Spain", EU27_2020 = "EU-27", FI = "Finland",
               FR = "France", HR = "Croatia", HU = "Hungary", IE = "Ireland", IT = "Italy", LT = "Lithuania",
               LU = "Luxembourg", LV = "Latvia", MT = "Malta", NL = "Netherlands", PL = "Poland", PT = "Portugal",
               RO = "Romania", SE = "Sweden", SI = "Slovenia", SK = "Slovakia")

# sheet "data", applications per million inhabitants by residence of the applicant, from 2016
# the values are numbered from 0, first all years of the first country, then all years of the second
x <- fromJSON(paste0(address, "&coop_ptn=APPL&unit=P_MHAB&sinceTimePeriod=2016"))
x$updated
data <- expand.grid(year = names(x$dimension$time$category$index), code = names(x$dimension$geo$category$index),
                    stringsAsFactors = FALSE)
data$per_million <- unlist(x$value)[as.character(seq_len(nrow(data)) - 1)]
data <- subset(data, code %in% names(countries))
data$country <- countries[data$code]
data$code[data$code == "EU27_2020"] <- "EU27"
data$year <- as.numeric(data$year)
data <- data[order(data$code, data$year), c("code", "country", "year", "per_million")]

# sheet "bulgaria", number of applications by applicant (APPL) and by inventor (INVT)
y <- fromJSON(paste0(address, "&unit=NR&geo=BG"))
bulgaria <- expand.grid(year = names(y$dimension$time$category$index), counted = names(y$dimension$coop_ptn$category$index),
                        stringsAsFactors = FALSE)
bulgaria$number <- unlist(y$value)[as.character(seq_len(nrow(bulgaria)) - 1)]
bulgaria <- data.frame(year = as.numeric(bulgaria$year[bulgaria$counted == "APPL"]),
                       by_applicant = bulgaria$number[bulgaria$counted == "APPL"],
                       by_inventor = bulgaria$number[bulgaria$counted == "INVT"])

source <- data.frame(item = c("source", "link", "sheet data", "sheet bulgaria", "note", "retrieved"),
                     text = c("Eurostat, table sdg_09_40, patent applications to the European Patent Office", address,
                              "Applications per million inhabitants, by country of residence of the applicant, from 2016",
                              "Number of applications from Bulgaria, by applicant from 2004 and by inventor from 2011",
                              "The last year is provisional", as.character(Sys.Date())))

data
bulgaria
write_xlsx(list(data = data, bulgaria = bulgaria, source = source), "epo_applications.xlsx")
