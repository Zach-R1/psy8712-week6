# Script Settings and Resources
setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
library(stringi)
library(tidyverse)
#
#

# Data Import
citations <- stri_read_lines("../data/cites.txt", encoding = "latin1")
citations_txt <- str_subset(citations, pattern = "\\s")
str_c("The number of blank lines eliminated was ", length(citations) - length(citations_txt))
str_c("The average number of characters/citation was", " ", mean(str_length(citations_txt))) #Added an empty string for readability 

# Data Cleaning
















# Analysis
