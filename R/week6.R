# Script Settings and Resources
setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
library(stringi)
library(tidyverse)



# Data Import
citations <- stri_read_lines("../data/cites.txt", encoding = "latin1")
citations_txt <- str_subset(citations, pattern = "\\s")
str_c("The number of blank lines eliminated was ", length(citations) - length(citations_txt))
str_c("The average number of characters/citation was", " ", mean(str_length(citations_txt))) #Added an empty string for readability 

# Data Cleaning
sample_n(citations_tbl, 20)

citations_tbl <- tibble(line = seq_along(citations_txt), cite = citations_txt) %>%
  mutate(authors = str_extract(cite, pattern = "^[^\\(]+"),
         year = str_extract(cite, pattern = "\\d{4}"),
         title = str_extract(cite, pattern = "(?<=\\(\\d{4}\\)\\.\\s).*?(?=\\.)"),
         journal_title = str_extract(cite, "(?<=\\.\\s)([^.]+)(?=,\\s\\d+,)"),
         book_title = if_else(is.na(journal_title), title, NA),
         journal_page_start = if_else(!is.na(journal_title), str_extract(cite, "(?<=,\\s)\\d+(?=[-?])"), NA),
         journal_page_end = if_else(!is.na(journal_title), str_extract(cite, "(?<=[-?])\\d+(?=\\.(?!\\n))"), NA),
         book_page_start = if_else(!is.na(book_title), str_extract(cite, "(?<=pp\\.)[\\s]?[\\divx]+(?=[-?])"), NA),
         book_page_end = if_else(!is.na(book_title),str_extract(cite, "(?<=[-?])[\\divx]+(?=\\))"), NA),
         doi = str_extract(cite, pattern = "(?<=doi:).*$"),
         perf_ref = str_detect(title, pattern = regex("performance", ignore_case = TRUE)),
         first_author = str_extract(authors, pattern = "^[^,\\s]+,?\\s*[A-Z]\\.?(?:[A-Z]\\.?)*"))

# Analysis
citations_tbl %>%
  summarize(
    cites = n(),
    first_authors = sum(!is.na(first_author)),
    articles = sum(!is.na(journal_title)),
    chapters = sum(!is.na(book_title))
  )



citations_tbl %>%
  filter(perf_ref, !is.na(journal_title)) %>%
  count(journal_name = journal_title, name = "frequency") %>% 
  slice_max(frequency, n = 10) %>%
  arrange(desc((frequency)))


citations_tbl %>% 
  count(citation = cite, name = "frequency") %>% 
  slice_max(frequency, n = 10) %>%
  arrange(desc(frequency))