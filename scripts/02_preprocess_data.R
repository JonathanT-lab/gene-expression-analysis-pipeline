library(dplyr)

df <- read.csv("data/gene_expression.csv")

# Log transform
df_log <- df
df_log[, -1] <- log2(df[, -1] + 1)

write.csv(df_log, "outputs/processed_data.csv", row.names = FALSE)

cat("Preprocessing complete.\n")