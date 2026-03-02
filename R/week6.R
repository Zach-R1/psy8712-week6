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
#sample_n(citations_tbl, 20)

citations_tbl <- tibble(line = seq_along(citations_txt), cite = citations_txt) %>%
  mutate(authors = str_extract(cite, pattern = "^[^\\(]+"),
         year = str_extract(cite, pattern = "\\d{4}"),
         title = str_match(cite, pattern = "\\(\\d{4}\\)\\.\\s(.+?)\\.")[,2])





#  year, title, journal_title, book_title, journal_page_start, journal_page_end, book_page_start, book_page_end, and doi 





# Analysis
