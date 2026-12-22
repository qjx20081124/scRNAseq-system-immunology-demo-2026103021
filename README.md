# scRNAseq-system-immunology-demo-2026103021

![R](https://img.shields.io/badge/R-%E2%89%A54.0-blue)
![Seurat](https://img.shields.io/badge/Seurat-v5-green)
![CI](https://img.shields.io/badge/CI-R%20syntax%20check-brightgreen)
![License](https://img.shields.io/badge/License-MIT-yellow)
![Status](https://img.shields.io/badge/version-v1.0.0-orange)

> 系统生物医学 · 医学组学与系统免疫学方向
> 单细胞转录组（scRNA-seq）基础分析流程的代码仓库
> 作者：全峻熙（学号 2026103021）｜课程：人工智能通识 · GitHub 进阶使用上机作业

---

## 1. Project overview｜项目简介

This repository contains R scripts for a basic scRNA-seq analysis workflow using **Seurat**.
The project is designed for medical omics and systems immunology research, especially for
immune cell heterogeneity analysis, quality control, clustering and marker gene visualization.

本仓库是 scRNA-seq 基础分析流程的可复现代码包：从 10X Genomics 表达矩阵出发，
完成**建库 → 质控 → 标准化 → 降维 → 聚类 → UMAP → marker 基因鉴定 → 免疫细胞 marker 可视化**
的完整链路，并把关键参数固定在 `docs/analysis_notes.md` 中，便于论文方法学撰写与课题交接。

## 2. Research field｜研究方向

Medical omics and systems immunology（医学组学与系统免疫学）。

## 3. Analysis workflow｜分析流程

本仓库包含 3 个 R 脚本，按编号顺序执行：

| 脚本 | 作用 |
| --- | --- |
| `scripts/01_create_seurat_object.R` | 读取 10X 数据、创建 Seurat 对象、计算线粒体基因比例 |
| `scripts/02_qc_cluster_marker.R` | 质控、标准化、高变基因、PCA、聚类、UMAP、marker 分析与可视化 |
| `scripts/03_annotation_export.R` | 按免疫 marker 打分做初步细胞类型注释，导出注释表与图表（进阶扩展） |

## 4. Directory structure｜目录结构

```text
scRNAseq-system-immunology-demo-2026103021/
├── README.md
├── LICENSE
├── CITATION.cff
├── CHANGELOG.md
├── CONTRIBUTING.md
├── .gitignore
├── .gitattributes
├── scRNAseq-system-immunology-demo.Rproj
├── scripts/
│   ├── 01_create_seurat_object.R
│   ├── 02_qc_cluster_marker.R
│   └── 03_annotation_export.R
├── data/
│   ├── raw/                # 本地原始数据，不上传
│   └── metadata/
│       └── sample_info.csv
├── results/
│   ├── objects/            # 大型 rds，不上传
│   └── tables/
│       └── example_cluster_markers.csv
├── figures/
│   └── figure1/            # 输出图件
├── docs/
│   ├── analysis_notes.md
│   ├── advanced-github-workflow.md
│   └── index.md            # GitHub Pages 首页
└── .github/
    ├── workflows/r-ci.yml
    ├── ISSUE_TEMPLATE/bug_report.md
    ├── ISSUE_TEMPLATE/feature_request.md
    ├── pull_request_template.md
    └── CODEOWNERS
```

## 5. Input data｜输入数据

10X Genomics 格式文件，本地存放于：

```text
data/raw/filtered_feature_bc_matrix/
├── barcodes.tsv.gz
├── features.tsv.gz
└── matrix.mtx.gz
```

> 原始测序数据体积大且可能含受试者信息，已在 `.gitignore` 中排除，**不进仓库**。
> 数据获取方式与伦理批件编号见 `docs/analysis_notes.md`。

## 6. Running order｜运行顺序

```bash
# 0. 建议先还原依赖环境（如使用 renv）
# Rscript -e 'renv::restore()'

Rscript scripts/01_create_seurat_object.R
Rscript scripts/02_qc_cluster_marker.R
Rscript scripts/03_annotation_export.R
```

在 RStudio / VS Code 中也可以直接打开 `scripts/*.R` 按顺序逐段运行。

## 7. Output files｜输出结果

```text
results/objects/01_raw_seurat_object.rds
results/objects/02_processed_seurat_object.rds
results/objects/03_annotated_seurat_object.rds
results/tables/cluster_markers.csv
results/tables/cell_annotation.csv
figures/figure1/QC_violin_before_filtering.pdf
figures/figure1/UMAP_clusters.pdf
figures/figure1/marker_dotplot.pdf
figures/figure1/featureplot_marker_genes.pdf
figures/figure1/UMAP_celltype.pdf
```

## 8. Advanced GitHub practice｜进阶功能索引

本仓库除满足基础上传要求外，还实践了以下 GitHub 进阶能力（详见
[`docs/advanced-github-workflow.md`](docs/advanced-github-workflow.md)）：

| 能力 | 落地位置 |
| --- | --- |
| 分支策略（main / dev / revision_1） | 仓库 Branches 页面 |
| 语义化标签与 Release | Tags `v1.0.0` |
| Issue 模板与 PR 模板 | `.github/ISSUE_TEMPLATE/`、`.github/pull_request_template.md` |
| GitHub Actions 持续集成 | `.github/workflows/r-ci.yml` |
| GitHub Pages 项目主页 | `docs/index.md` |
| 代码所有者与协作规范 | `.github/CODEOWNERS`、`CONTRIBUTING.md` |
| 大文件治理 | `.gitignore` + `.gitattributes` |
| 版本与变更记录 | `CHANGELOG.md` |
| 学术引用元数据 | `CITATION.cff` |
| 开源许可 | `LICENSE`（MIT） |

## 9. Notes｜说明

- 大型测序数据与大型 Seurat 对象**不上传** GitHub，仅保存代码、文档与小型结果表。
- 人类样本线粒体基因前缀为 `MT-`，小鼠样本为 `mt-`，脚本中已注释说明。
- 参数阈值需按物种、组织来源、测序深度调整，当前取值仅为演示默认值。

## 10. Contact｜联系方式

- 作者：全峻熙
- 学号：2026103021
- 单位：暨南大学
- 邮箱：your_email@jnu.edu.cn（占位，推送前替换为本人常用邮箱）
