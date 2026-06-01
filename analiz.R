# Kitabxanalar
library(tidyverse)

# Məlumatları yükle
data <- read.csv("main_products_csv.csv")

# Məhsul sayını hesabla
yekun <- data.frame(table(data$mehsul_ad))

# Top 10
top10 <- top_n(yekun, 10)

# CSV kimi saxla
write.csv(yekun, "main_products_csv.csv", row.names = FALSE)
write.csv(top10, "top10_products.csv", row.names = FALSE)