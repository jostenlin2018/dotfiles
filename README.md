# dotfiles

個人開發環境設定，包含 Cursor 和 Claude Code 的全域規則。

## 目錄結構

```
dotfiles/
├── claude/
│   └── CLAUDE.md                          # Claude Code CLI 全域規則
├── cursor/
│   └── skills/
│       └── karpathy-guidelines/
│           └── SKILL.md                   # Cursor Agent Skill
├── install.ps1                            # Windows 安裝腳本
├── install.sh                            # macOS / Linux 安裝腳本
└── README.md
```

## 安裝方式

### 在新電腦上首次安裝

**Windows (PowerShell)：**
```powershell
git clone https://github.com/<你的帳號>/dotfiles.git "$HOME\dotfiles"
cd "$HOME\dotfiles"
pwsh install.ps1
```

**macOS / Linux：**
```bash
git clone https://github.com/<你的帳號>/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash install.sh
```

安裝腳本會建立 symlink，之後只要更新 repo，所有電腦的設定同步生效。

## 包含的規則

### Karpathy 程式設計準則

適用於 Cursor (`/karpathy-guidelines`) 與 Claude Code CLI（自動全域載入）：

1. 寫最少的程式碼，不預先泛化
2. 避免不必要的抽象與設計模式
3. 可讀性優於聰明技巧
4. 逐步迭代，小步提交
5. 刪除 Dead Code，保持精簡
