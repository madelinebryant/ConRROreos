#trialling a script to see if we can commit / push and pull
library(knitr)

data<-read.csv("data.csv")

#importing cleaned dataset from Sohaib

library("openxlsx")
library(here)

data_A <- read.xlsx(xlsxFile=here("A.xlsx")) 
data_B <- read.xlsx(xlsxFile = here("B.xlsx"))
data_B <- read.xlsx(xlsxFile = here("B.xlsx"))
data_P <- read.xlsx(xlsxFile = here("P.xlsx"))
SouthEast <- read.xlsx(xlsxFile = here("SouthEast.xlsx"))

data <- read.csv("data.csv")

POP <- readRDS("POP.rds")


summary(data)
class(data)
str(data)
data$Region <- "Z"

data_backup <- data

dput(unique(data$Gender))
MAP <- c("F"="F", "M"="M", "GD"="Other", "PNTS"="Other")
data$GENDER <- MAP[data$Gender]


dput(unique(data$PH))
MAP_PH <- c("No"="N", "Yes, often"="Y", "Yes, sometimes"="Y")
data$Physical <- MAP_PH[data$PH]

unique(data$MH)
unique(data$Belief)

data$MH <- as.factor(data$MH)
data$Belief <- as.factor(data$Belief)
data$Physical <- as.factor(data$Physical)
data$GENDER <- as.factor(data$GENDER)

str(data)

#part 1: running a binomial regression 

#set independent variables: physical health, mental health
#set dependent variable: belief 

glm(Belief~Physical+MH,data=data, family="binomial")
model<-glm(Belief~Physical+MH,data=data, family="binomial")
plot(model) #allows us to visualise assumptions 

