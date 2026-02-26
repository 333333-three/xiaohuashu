# 将项目推送到 GitHub
# 使用前请先在 https://github.com/new 创建新仓库，然后把下面的 YOUR_USERNAME 和 YOUR_REPO 替换成你的用户名和仓库名

param(
    [Parameter(Mandatory=$true)]
    [string]$RepoUrl
)

if (-not (git status 2>$null)) {
    Write-Host "错误: 当前目录不是 Git 仓库。" -ForegroundColor Red
    exit 1
}

$remote = git remote get-url origin 2>$null
if ($remote) {
    Write-Host "已存在远程 origin: $remote" -ForegroundColor Yellow
    $confirm = Read-Host "是否改为新地址? (y/n)"
    if ($confirm -ne 'y') { exit 0 }
    git remote remove origin
}

git remote add origin $RepoUrl
Write-Host "已添加远程: $RepoUrl" -ForegroundColor Green
Write-Host "正在推送到 origin main ..." -ForegroundColor Cyan
git push -u origin main
if ($LASTEXITCODE -eq 0) {
    Write-Host "推送成功！" -ForegroundColor Green
} else {
    Write-Host "推送失败，请检查网络和 GitHub 认证。" -ForegroundColor Red
}
