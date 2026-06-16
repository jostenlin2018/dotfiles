# dotfiles install script for Windows
# Run with: pwsh install.ps1

$DOTFILES = $PSScriptRoot

function New-Link {
    param($Source, $Target)

    $targetDir = Split-Path $Target -Parent
    if (-not (Test-Path $targetDir)) {
        New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
    }

    if (Test-Path $Target) {
        Write-Host "  [skip] 已存在: $Target" -ForegroundColor Yellow
        return
    }

    try {
        New-Item -ItemType SymbolicLink -Path $Target -Target $Source -ErrorAction Stop | Out-Null
        Write-Host "  [ok]   symlink: $Target" -ForegroundColor Green
    } catch {
        # 若無 symlink 權限（需 Developer Mode 或管理員），改用複製
        Copy-Item -Path $Source -Destination $Target -Force
        Write-Host "  [copy] 已複製: $Target (無 symlink 權限，改用複製)" -ForegroundColor Cyan
    }
}

Write-Host "`n=== dotfiles 安裝開始 ===" -ForegroundColor Magenta

Write-Host "`n[Claude Code]"
New-Link "$DOTFILES\claude\CLAUDE.md" "$HOME\.claude\CLAUDE.md"

Write-Host "`n[Cursor Skills]"
New-Link "$DOTFILES\cursor\skills\karpathy-guidelines" "$HOME\.cursor\skills\karpathy-guidelines"

Write-Host "`n=== 安裝完成 ===" -ForegroundColor Magenta
