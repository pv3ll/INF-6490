library(tidyverse)
library(readxl)
library(Hmisc)

data_set <- read_excel("C:\\Users\\Pearl\\OneDrive - Wayne State University\\Documents\\Coding\\Annual_Macroeconomic_Factors.xlsx")
head(data_set)

model <- lm(data = data_set, House_Price_Index ~ Unemployment_Rate)
preds <- data.frame(Unemployment_Rate = 3.1)
predict(model, newdata = preds)
summary(model)

plot(model, pch = 16, col = "blue")
abline(model)

