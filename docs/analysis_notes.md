# Analysis notes

## Project

scRNAseq-system-immunology-demo-2026103021

## Research field

Medical omics and systems immunology

## Data type

Single-cell RNA-seq（10X Genomics 3' 端，Illumina 平台）

## Main software

- R（>= 4.0）
- Seurat（v5）
- dplyr
- ggplot2
- patchwork
- tibble

## Input data

The input data should be stored locally in:

```text
data/raw/filtered_feature_bc_matrix/
```

原始数据不入库；如需复现，请联系作者获取（或按 README 中的公共数据库编号下载）。

## QC parameters

```text
min.cells = 3
min.features = 200
nFeature_RNA > 200
nFeature_RNA < 6000
percent.mt < 15
```

## Dimensional reduction and clustering parameters

```text
Variable genes = 3000
PCA dimensions = 1:30
Resolution = 0.5
UMAP dimensions = 1:30
```

## Marker gene analysis

```text
only.pos = TRUE
min.pct = 0.25
logfc.threshold = 0.25
```

## Cell type annotation

基于 canonical marker 的 `AddModuleScore` 打分，按 cluster 平均得分最高者赋标签，
共 6 类：T_cell、B_cell、NK_cell、Mono_Macro、Neutrophil、Proliferating。

## Reproducibility

- 分支 `main` 对应投稿版本（v1.0.0）
- 分支 `revision_1` 对应第一轮返修版本（percent.mt < 10、resolution = 0.8）
- 每次参数调整都记录在 `CHANGELOG.md` 与 Git 提交信息中

## Notes

These parameters should be adjusted according to species, tissue source, sequencing depth and biological question.

For human data, mitochondrial genes usually start with MT-.

For mouse data, mitochondrial genes usually start with mt-.
