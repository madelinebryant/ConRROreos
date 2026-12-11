#test script

library("openxlsx")
library(here)

data_A <- read.xlsx(xlsxFile=here("A.xlsx")) 
data_B <- read.xlsx(xlsxFile = here("B.xlsx"))
data_B <- read.xlsx(xlsxFile = here("B.xlsx"))
data_P <- read.xlsx(xlsxFile = here("P.xlsx"))
SouthEast <- read.xlsx(xlsxFile = here("SouthEast.xlsx"))



data <- read.csv("data.csv")
