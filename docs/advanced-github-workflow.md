# GitHub 进阶使用说明

本文件记录本仓库在"能上传"之外，进一步实践的 GitHub 协作与工程化能力。
每一条都对应仓库中一个可点开、可验证的位置。

---

## 1. 分支策略：main / dev / revision_1

| 分支 | 角色 | 内容 |
| --- | --- | --- |
| `main` | 稳定版 | 与已完成的图表、方法学描述一致，随时可交付 |
| `dev` | 开发版 | 新增脚本（如 `03_annotation_export.R`）先在此验证 |
| `revision_1` | 返修版 | 审稿意见驱动的参数调整，不污染 `main` |

```bash
git switch -c dev                     # 从 main 切出开发分支
git switch -c revision_1 main         # 从 main 切出返修分支
git switch main                       # 切回稳定分支
git branch                            # 查看所有分支
```

**为什么这样分**：论文投稿后，`main` 必须保持"能复现出投稿图"的状态；
返修往往要改阈值、改分辨率，如果直接改 `main`，原始结果就再也回不去了。

---

## 2. 标签与 Release

```bash
git tag -a v1.0.0 -m "First reproducible release of the scRNA-seq workflow"
git push origin v1.0.0
```

在 GitHub 的 **Releases → Draft a new release** 中选择 `v1.0.0`，
自动生成源码压缩包（zip / tar.gz），审稿人或合作者可直接下载对应版本，而不是拉到"最新但没验证过"的代码。

---

## 3. Issue 模板与 PR 模板

- `.github/ISSUE_TEMPLATE/bug_report.md`：报告"跑不通"的问题，强制填写复现步骤、R 版本、报错信息；
- `.github/ISSUE_TEMPLATE/feature_request.md`：提出新增分析模块的需求；
- `.github/pull_request_template.md`：PR 必须说明"改了什么、为什么改、如何验证"，避免"只改了一个数字"式提交。

流程：**Issue 提需求 → 分支改代码 → 开 PR → Code Owner 审核 → 合并 → 关闭 Issue**。
每一次代码变更都能追溯到"为什么"。

---

## 4. GitHub Actions 持续集成

工作流文件：`.github/workflows/r-ci.yml`

每次 `push` 与 `pull_request` 触发，自动完成两件事：

1. **R 语法检查**：用 `parse()` 逐个解析 `scripts/*.R`，语法错误立刻红灯；
2. **仓库体检**：扫描工作区是否存在 >5 MB 的文件，防止误提交大型 `.rds` 或 `.mtx.gz`。

效果：在本地"能跑"不等于"提交正确"，CI 是最后一道闸门。
绿色勾号出现在提交记录旁，也出现在 PR 页面底部。

---

## 5. GitHub Pages 项目主页

`docs/index.md` 作为 Pages 源，展示项目简介、脚本清单与关键参数表。
设置路径：**Settings → Pages → Source: Deploy from a branch → main / docs**。

作用：把"读代码"的门槛降为"看网页"，导师和合作者不用装 R 就能理解流程。

---

## 6. CODEOWNERS 与协作规范

`.github/CODEOWNERS` 指定 `scripts/` 目录的审查人。
配合 **Settings → Branches → Add branch protection rule**：
要求 `main` 的合并必须经过 1 个 approve、且 CI 通过，禁止直接 push。

这模拟了真实课题组的"负责人把关"机制：学生提交、负责人审查、确认后合并。

---

## 7. 大文件治理

`.gitignore` 与 `.gitattributes` 双管齐下：

- `.gitignore` 在**跟踪前**就排除 `*.rds`、`*.gz`、`data/raw/`、`results/objects/`；
- `.gitattributes` 统一换行符，并把二进制文件标记为 `binary`，避免 diff 爆炸；
- 万一已经 `git add` 了大文件：

```bash
git reset                                    # 撤回暂存（未 commit）
git rm --cached results/objects/big.rds      # 已 commit 但未 push
git commit -m "chore: remove large Seurat object from Git tracking"
```

- 确实需要版本化大对象时，再启用 Git LFS（`.gitattributes` 中已留注释模板）。

---

## 8. 常见进阶操作清单

```bash
# 查看提交历史（单行）
git log --oneline --graph --all

# 查看某次提交改了什么
git show <commit_id>

# 暂存未完成的修改
git stash push -m "wip: tuning resolution"

# 把 dev 的最新改动同步到当前分支
git switch revision_1
git merge dev

# 撤销工作区对某文件的修改
git restore scripts/02_qc_cluster_marker.R

# 修改最近一次提交信息
git commit --amend -m "fix: correct mitochondrial threshold"
```

---

## 9. 课程作业对应关系

| 教程要求 | 本仓库实现 |
| --- | --- |
| 建立项目目录结构 | `scripts/ data/ results/ figures/ docs/` 完整落地 |
| 写 README / .gitignore | 已写，且补充 LICENSE、CITATION、CHANGELOG |
| 两个 R 脚本 | `01`、`02` 严格按教程实现，另有 `03` 扩展 |
| git init / add / commit / push | `main` 分支含多次语义化提交 |
| 大文件不上传 | `.gitignore` 生效，CI 二次校验 |
| 返修分支 | `revision_1` 分支已建立 |
| 进阶能力 | Actions、Pages、Issue/PR 模板、CODEOWNERS、Release、标签 |
