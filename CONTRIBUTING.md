# 贡献指南（Contributing Guide）

本仓库用于课题组内部协作与课程作业演示。任何修改请遵循以下约定。

## 1. 分支约定

| 分支 | 用途 | 说明 |
| --- | --- | --- |
| `main` | 稳定版本 | 只接受通过 PR 合并的代码，对应可复现的分析结果 |
| `dev` | 开发版本 | 日常新增脚本、调试参数在此分支进行 |
| `revision_N` | 论文返修版本 | 第 N 轮审稿意见对应的分析，例如 `revision_1` |

## 2. 提交信息规范

采用 Conventional Commits 风格，一句话说清"改了什么、为什么改"：

```text
feat:  add cell annotation script based on marker scoring
fix:   correct mitochondrial gene pattern for mouse data
docs:  update QC thresholds in analysis notes
chore: add CODEOWNERS and PR template
```

**不推荐**：`update`、`test`、`111`、`final`、`修改`。

## 3. 提交流程

```bash
git checkout -b dev                 # 从 main 切出开发分支
# ... 修改代码 ...
git add scripts/02_qc_cluster_marker.R
git commit -m "fix: tighten mitochondrial filtering threshold to 15"
git push -u origin dev
```

随后在 GitHub 上发起 Pull Request：`dev → main`，填写 PR 模板，等待 Code Owner 审核。

## 4. 代码风格

- 一个分析模块一个脚本，文件名以两位数字编号开头；
- 每个脚本开头写清 Purpose / Input / Output 注释块；
- 参数集中在脚本前部，避免散落在绘图函数中；
- 关键参数同步更新到 `docs/analysis_notes.md`。

## 5. 数据规范

- **严禁**提交原始测序数据（fastq/bam）、完整表达矩阵、大型 `.rds`、含受试者隐私的表格；
- 小型 metadata、marker 结果表可提交；
- 若确需跟踪大文件，先与仓库管理员确认并启用 Git LFS。
