df <- read.csv(file.choose())
head(df)

install.packages("dplyr")
library(dplyr)

counts <- count(df, Parts)

top3 <- slice_max(counts, n, n = 3, with_ties = FALSE)
top3 <- prod(top3$Parts)
print(top3)

bottom3 <- slice_min(counts, n, n = 3, with_ties = FALSE)
bottom3 <- prod(bottom3$Parts)
print(bottom3)