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

#Cleaning
dput(unique(data$Gender))
MAP <- c("F"="F", "M"="M", "GD"="Other", "PNTS"="Other")
data$GENDER <- MAP[data$Gender]

dput(unique(data$PH))
MAP_PH <- c("No"="N", "Yes, often"="Y", "Yes, sometimes"="Y")
data$Physical <- MAP_PH[data$PH]

data$MH <- as.factor(data$MH)
data$Belief <- as.factor(data$Belief)
data$Physical <- as.factor(data$Physical)
data$GENDER <- as.factor(data$GENDER)

#Working on Question 3

#Proportion of male/female
table(data$GENDER)
total <- 22 + 3 + 9

table(data_RDS$Gender)
?prop.table()
