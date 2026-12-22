@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

if not exist ".git" (
  echo.
  echo [错误] 请把这个 bat 文件放进解压后的项目文件夹里再双击运行。
  echo.
  pause
  exit /b 1
)

echo ============================================
echo   scRNA-seq 项目 GitHub 一键推送
echo ============================================
echo.
echo 推送前请确认：
echo   1. 已在 GitHub 建好空仓库 scRNAseq-system-immunology-demo-2026103021
echo   2. 建仓库时没有勾选 README / .gitignore / license
echo.
set /p GHUSER=请输入你的 GitHub 用户名（不是邮箱）：

if "%GHUSER%"=="" (
  echo [错误] 用户名不能为空。
  pause
  exit /b 1
)

echo.
echo 正在配置远程地址...
git remote remove origin >nul 2>nul
git remote add origin https://github.com/%GHUSER%/scRNAseq-system-immunology-demo-2026103021.git
git branch -M main

echo 正在推送 main 分支（首次会弹出浏览器登录，请完成授权）...
git push -u origin main
if errorlevel 1 goto fail

echo 正在推送 dev 分支...
git push origin dev
echo 正在推送 revision_1 分支...
git push origin revision_1
echo 正在推送 v1.0.0 标签...
git push origin v1.0.0

echo.
echo ============================================
echo   完成。仓库地址：
echo   https://github.com/%GHUSER%/scRNAseq-system-immunology-demo-2026103021
echo ============================================
echo 下一步：把上面的地址发到 3546709748@qq.com
echo         邮件主题：作业_04_全峻熙_2026103021
echo.
pause
exit /b 0

:fail
echo.
echo [失败] push 没有成功，常见原因：
echo   - GitHub 上还没建同名仓库，或仓库名拼写不一致
echo   - 远程仓库勾选了 README，导致历史冲突：先执行 git pull --rebase origin main
echo   - 浏览器登录授权没有完成
echo.
pause
exit /b 1
