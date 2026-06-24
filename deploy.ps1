# GitHub Pages 部署脚本
# 用法：在 PowerShell 中运行 .\deploy.ps1
# 首次使用前请先安装 Git：https://git-scm.com/download/win

$ErrorActionPreference = "Stop"
$SiteRoot = $PSScriptRoot

function Require-Git {
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        Write-Host ""
        Write-Host "未检测到 Git，请先安装：" -ForegroundColor Yellow
        Write-Host "  https://git-scm.com/download/win" -ForegroundColor Cyan
        Write-Host "安装完成后关闭并重新打开 PowerShell，再运行本脚本。" -ForegroundColor Yellow
        exit 1
    }
}

Require-Git
Set-Location $SiteRoot

if (-not (Test-Path ".git")) {
    git init
    git branch -M main
}

git add .
$status = git status --porcelain
if (-not $status) {
    Write-Host "没有需要提交的更改。" -ForegroundColor Green
} else {
    git commit -m "Update portfolio website"
}

$remote = git remote get-url origin 2>$null
if (-not $remote) {
    Write-Host ""
    Write-Host "还没有关联 GitHub 仓库。请按以下步骤操作：" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. 打开 https://github.com/new 创建仓库" -ForegroundColor White
    Write-Host "   - 仓库名建议：portfolio" -ForegroundColor Gray
    Write-Host "   - 选择 Public" -ForegroundColor Gray
    Write-Host "   - 不要勾选 Add README" -ForegroundColor Gray
    Write-Host ""
    Write-Host "2. 创建后执行（把 YOUR_USERNAME 换成你的 GitHub 用户名）：" -ForegroundColor White
    Write-Host '   git remote add origin https://github.com/YOUR_USERNAME/portfolio.git' -ForegroundColor Cyan
    Write-Host "   git push -u origin main" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "3. 在 GitHub 仓库 Settings -> Pages 中：" -ForegroundColor White
    Write-Host "   Source: Deploy from a branch" -ForegroundColor Gray
    Write-Host "   Branch: main / (root)" -ForegroundColor Gray
    Write-Host ""
    Write-Host "4. 等待 1-3 分钟，访问：" -ForegroundColor White
    Write-Host "   https://YOUR_USERNAME.github.io/portfolio/" -ForegroundColor Cyan
    exit 0
}

Write-Host "正在推送到 GitHub..." -ForegroundColor Cyan
git push -u origin main
Write-Host ""
Write-Host "推送完成！若已开启 GitHub Pages，访问：" -ForegroundColor Green
Write-Host "  https://<你的用户名>.github.io/portfolio/" -ForegroundColor Cyan
