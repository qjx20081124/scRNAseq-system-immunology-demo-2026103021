# scRNA-seq 基础分析流程 · 项目主页

**scRNAseq-system-immunology-demo-2026103021**
医学组学与系统免疫学方向 · 全峻熙（2026103021）

---

## 这个项目做什么

把一份 10X Genomics 单细胞表达矩阵，走完一条可复现的基础分析链路：

```text
表达矩阵 → Seurat 对象 → 质控 → 标准化 → 高变基因 → PCA → 聚类 → UMAP
        → marker 基因 → 免疫 marker 可视化 → 初步细胞类型注释
```

## 三个脚本

| 编号 | 脚本 | 关键输出 |
| --- | --- | --- |
| 01 | `01_create_seurat_object.R` | `01_raw_seurat_object.rds` |
| 02 | `02_qc_cluster_marker.R` | 质控图、UMAP、DotPlot、marker 表 |
| 03 | `03_annotation_export.R` | 细胞注释表、UMAP_celltype |

## 关键参数速查

| 参数 | 取值 | 含义 |
| --- | --- | --- |
| `min.cells` | 3 | 基因至少在 3 个细胞中表达才保留 |
| `min.features` | 200 | 细胞至少检出 200 个基因 |
| `nFeature_RNA` | 200–6000 | 过滤空滴与双细胞 |
| `percent.mt` | < 15 | 过滤濒死/破损细胞 |
| `nfeatures` | 3000 | 高变基因数量 |
| `dims` | 1:30 | PCA / UMAP 使用维度 |
| `resolution` | 0.5 | 聚类分辨率 |

## 为什么用 GitHub 管理

单细胞分析会反复调参，靠 `analysis_final_v3_真的最终版.R` 命名迟早失控。
用 Git 记录每次改动、用分支隔离返修版本、用 Actions 每次提交自动检查脚本语法，
才能保证"三个月后的自己"和"隔壁工位的同学"都能跑出同一张图。

## 仓库导航

- 参数与方法学：[`analysis_notes.md`](analysis_notes.md)
- 进阶协作流程：[`advanced-github-workflow.md`](advanced-github-workflow.md)
- 源码目录：`../scripts/`
