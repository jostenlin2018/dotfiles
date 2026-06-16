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
git clone https://github.com/jostenlin2018/dotfiles.git "$HOME\dotfiles"
cd "$HOME\dotfiles"
pwsh install.ps1
```

**macOS / Linux：**
```bash
git clone https://github.com/jostenlin2018/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash install.sh
```

安裝腳本會建立 symlink，之後只要更新 repo，所有電腦的設定同步生效。

## 新增 Rule 或 Skill

### 不同類型放哪裡

| 想新增的東西 | 放哪裡 |
|-------------|--------|
| Claude Code 全域原則（所有專案） | `claude/CLAUDE.md` 直接追加內容 |
| 新的 Cursor Skill | `cursor/skills/<skill-名稱>/SKILL.md` |
| 特定專案的 Cursor Rule | 直接在該專案的 `.cursor/rules/` 建立，不放 dotfiles |

### 新增 Cursor Skill 步驟

1. 在 `cursor/skills/` 建立新目錄與 `SKILL.md`

```
cursor/skills/新-skill-名稱/
└── SKILL.md
```

2. 在 `install.ps1` 新增一行（Windows）：

```powershell
New-Link "$DOTFILES\cursor\skills\新-skill-名稱" "$HOME\.cursor\skills\新-skill-名稱"
```

3. 在 `install.sh` 新增一行（macOS / Linux）：

```bash
link "$DOTFILES/cursor/skills/新-skill-名稱" "$HOME/.cursor/skills/新-skill-名稱"
```

4. commit 並推上 GitHub：

```powershell
cd "$HOME\dotfiles"
git add .
git commit -m "feat: add 新-skill-名稱 skill"
git push
```

### 其他電腦同步新設定

```powershell
cd "$HOME\dotfiles"
git pull
pwsh install.ps1   # 已存在的 symlink 會自動 skip，只建立新的
```

## 包含的規則

### Karpathy 程式設計準則

適用於 Cursor (`/karpathy-guidelines`) 與 Claude Code CLI（自動全域載入）：

1. 寫最少的程式碼，不預先泛化
2. 避免不必要的抽象與設計模式
3. 可讀性優於聰明技巧
4. 逐步迭代，小步提交
5. 刪除 Dead Code，保持精簡
