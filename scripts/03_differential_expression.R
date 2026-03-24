library(dplyr)

df <- read.csv("outputs/processed_data.csv")

control <- df[, 2:4]
treatment <- df[, 5:7]

results <- data.frame(
  Gene = df$Gene,
  logFC = rowMeans(treatment) - rowMeans(control),
  pvalue = apply(df[, -1], 1, function(x) {
    t.test(x[1:3], x[4:6])$p.value
  })
)

results$significant <- ifelse(results$pvalue < 0.05, "Yes", "No")

write.csv(results, "outputs/deg_results.csv", row.names = FALSE)

print(results)