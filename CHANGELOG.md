# Changelog

本项目遵循 [Semantic Versioning](https://semver.org/) 与
[Keep a Changelog](https://keepachangelog.com/) 规范。

## [Unreleased]

### Planned
- 引入 `renv.lock` 固定依赖版本
- 增加 CellChat 细胞通讯分析模块

## [v1.0.0] - 2026-12-22

### Added
- 初始化仓库与目录结构（scripts / data / results / figures / docs）
- `01_create_seurat_object.R`：读取 10X 矩阵并构建 Seurat 对象
- `02_qc_cluster_marker.R`：质控、标准化、PCA、聚类、UMAP、marker 分析与可视化
- `03_annotation_export.R`：基于 marker 打分的初步细胞类型注释与结果导出
- `docs/analysis_notes.md`：关键参数与方法学记录
- GitHub Actions 工作流：R 脚本语法检查 + 大文件体检
- Issue / PR 模板、CODEOWNERS、贡献指南、MIT 许可证、CITATION 元数据

### Changed
- 线粒体比例过滤阈值由 `percent.mt < 20` 收紧为 `percent.mt < 15`

## [v1.1.0-revision.1] - 2026-12-22

### Changed
- 为满足审稿意见，将 `percent.mt` 阈值进一步收紧至 `10`，并补充中性粒细胞 / 炎性髓系 marker（`S100A8`、`S100A9`）
- 聚类分辨率由 `0.5` 调整为 `0.8`，用于检验亚群结构稳定性

### Notes
- 该版本位于分支 `revision_1`，不进入 `main`，避免影响投稿版本的可复现性
