# 03_annotation_export.R
# Purpose:
#   Preliminary cell type annotation based on canonical immune marker scores,
#   then export the annotation table and UMAP by cell type.
#
# Input:
#   results/objects/02_processed_seurat_object.rds
#
# Output:
#   results/objects/03_annotated_seurat_object.rds
#   results/tables/cell_annotation.csv
#   figures/figure1/UMAP_celltype.pdf
#
# Note:
#   This is a rule-based (marker scoring) annotation for demonstration only.
#   Manual curation and differential abundance testing are required before
#   any biological conclusion is drawn.
#
# Author: 全峻熙 (2026103021)
# Updated: 2026-12-22

library(Seurat)
library(dplyr)

# 1. Load processed object
seu <- readRDS("results/objects/02_processed_seurat_object.rds")

# 2. Canonical marker panel
marker_sets <- list(
  T_cell        = c("CD3D", "CD3E", "TRAC"),
  B_cell        = c("MS4A1", "CD79A"),
  NK_cell       = c("NKG7", "GNLY"),
  Mono_Macro    = c("LYZ", "LST1", "FCGR3A", "MS4A7"),
  Neutrophil    = c("S100A8", "S100A9"),
  Proliferating = c("MKI67", "TOP2A")
)

# 3. Score each cell
for (cell_type in names(marker_sets)) {
  seu <- AddModuleScore(
    seu,
    features = list(marker_sets[[cell_type]]),
    name = cell_type
  )
}

score_cols <- paste0(names(marker_sets), "1")

# 4. Assign each cluster the cell type with the highest mean score
cluster_scores <- seu@meta.data %>%
  select(seurat_clusters, all_of(score_cols)) %>%
  group_by(seurat_clusters) %>%
  summarise(across(everything(), mean), .groups = "drop")

cluster_label <- apply(
  cluster_scores[, score_cols],
  1,
  function(x) names(marker_sets)[which.max(x)]
)

label_map <- setNames(cluster_label, cluster_scores$seurat_clusters)
seu$cell_type <- unname(label_map[as.character(seu$seurat_clusters)])

# 5. Export annotation table
annotation_table <- seu@meta.data %>%
  tibble::rownames_to_column("cell_barcode") %>%
  select(cell_barcode, seurat_clusters, cell_type, nFeature_RNA, nCount_RNA, percent.mt)

write.csv(
  annotation_table,
  file = "results/tables/cell_annotation.csv",
  row.names = FALSE
)

# 6. UMAP by cell type
pdf(
  file = "figures/figure1/UMAP_celltype.pdf",
  width = 7,
  height = 5
)

print(
  DimPlot(
    seu,
    reduction = "umap",
    group.by = "cell_type",
    label = TRUE,
    repel = TRUE
  )
)

dev.off()

# 7. Save annotated object
saveRDS(
  seu,
  file = "results/objects/03_annotated_seurat_object.rds"
)
