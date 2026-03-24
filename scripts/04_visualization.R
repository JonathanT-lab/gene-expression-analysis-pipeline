library(ggplot2)
library(pheatmap)

df <- read.csv("outputs/processed_data.csv")
deg <- read.csv("outputs/deg_results.csv")

# PCA
data_matrix <- t(df[, -1])
pca <- prcomp(data_matrix)

pca_df <- data.frame(pca$x, Group = rep(c("Control", "Treatment"), each = 3))

png("outputs/pca_plot.png", width = 1600, height = 900, res = 150)
ggplot(pca_df, aes(PC1, PC2, color = Group)) +
  geom_point(size = 4) +
  ggtitle("PCA Plot")
dev.off()

# Volcano plot
png("outputs/volcano_plot.png", width = 1600, height = 900, res = 150)
ggplot(deg, aes(logFC, -log10(pvalue), color = significant)) +
  geom_point() +
  ggtitle("Volcano Plot")
dev.off()

# Heatmap
matrix_data <- as.matrix(df[, -1])
rownames(matrix_data) <- df$Gene

png("outputs/heatmap.png", width = 1200, height = 1000)
pheatmap(matrix_data)
dev.off()

cat("Visualization complete.\n")