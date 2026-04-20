library(DESeq2)
library(pheatmap)

run_deseq <- function(counts, metadata) {
  counts_mat <- as.matrix(counts[,-1])
  rownames(counts_mat) <- counts$gene
  
  coldata <- metadata
  rownames(coldata) <- coldata$sample
  
  dds <- DESeqDataSetFromMatrix(
    countData = counts_mat,
    colData = coldata,
    design = ~ condition
  )
  
  dds <- DESeq(dds)
  return(dds)
}

make_heatmap_data <- function(dds, n_genes = 20) {
  
  # variance stabilizing transform
  vsd <- vst(dds, blind = TRUE)
  mat <- assay(vsd)
  
  # pick most variable genes
  vars <- apply(mat, 1, var)
  top_genes <- names(sort(vars, decreasing = TRUE))[1:n_genes]
  
  mat[top_genes, ]
}

make_heatmap <- function(mat, metadata, file = "output/heatmap.png") {
  
  dir.create("output", showWarnings = FALSE)
  
  annotation <- data.frame(condition = metadata$condition)
  rownames(annotation) <- metadata$sample
  
  png(file)
  pheatmap::pheatmap(mat, scale = "row", annotation_col = annotation)
  dev.off()
  
  file
}