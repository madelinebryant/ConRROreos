data <- read.csv("data.csv")
class(data$Age)
data$Region <- "Z"
data$Gender <- as.factor(data$Gender)

#Changing all of the yes/no

library("openxlsx")
library(here)

data_A <- read.xlsx(xlsxFile=here("A.xlsx")) 
data_B <- read.xlsx(xlsxFile = here("B.xlsx"))
data_B <- read.xlsx(xlsxFile = here("B.xlsx"))
data_P <- read.xlsx(xlsxFile = here("P.xlsx"))
SouthEast <- read.xlsx(xlsxFile = here("SouthEast.xlsx"))

data_RDS <- readRDS("POP.rds")


#Working on Question 3
