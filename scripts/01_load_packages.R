required_packages <- c("ggplot2", "pheatmap", "dplyr")

install_if_missing <- function(pkg) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg, dependencies = TRUE)
  }
}

invisible(lapply(required_packages, install_if_missing))

library(ggplot2)
library(pheatmap)
library(dplyr)

cat("Packages loaded.\n")