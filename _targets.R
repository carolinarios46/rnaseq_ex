library(targets)
library(readr)

source("deseq2.R")

tar_option_set(packages = c("DESeq2", "pheatmap"))

list(
  tar_target(counts, read_csv("data/counts.csv")),
  tar_target(metadata, read_csv("data/metadata.csv")),
  tar_target(dds, run_deseq(counts, metadata)),
  tar_target(
    heatmap_mat,
    make_heatmap_data(dds)
  ),
  tar_target(heatmap_plot, make_heatmap(heatmap_mat, metadata), format = "file")
)