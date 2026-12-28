# Local Workspace Starter

🌱 A free seed from [TheSeedWorks](https://github.com/zero04251991) — *free seeds, open worlds.*

A one-click starter that builds a tidy **local workspace HQ** on your own Windows PC: a clean folder structure for projects, simple money ledgers, reusable templates, and a privacy-first `.gitignore` — so your work, your numbers, and your personal files stay organised and stay yours.

No cloud account. No subscription. Everything lives on your machine.

## Quick start

1. Download or clone this repo.
2. Right-click `setup.ps1` → **Run with PowerShell** (or run `powershell -ExecutionPolicy Bypass -File .\setup.ps1`).
3. Done — your workspace is created at `C:\Users\<you>\MyWorkspaceHQ` (change it with `-BasePath`).

```powershell
# Custom location or name
.\setup.ps1 -BasePath "D:\Work" -RootName "StudioHQ"
```

The script is safe to re-run: it never overwrites files you already have.

## What you get

```
MyWorkspaceHQ/
├─ 01-Projects/        # one folder per project
├─ 02-Finance/         # income / expense ledgers (CSV, opens in Excel)
├─ 03-Templates/       # reusable templates library
├─ 04-Assets/          # images, media, reference material
├─ 05-Archive/         # finished work, kept but out of the way
├─ .gitignore          # privacy-first: finance & personal files excluded from git
└─ start-hq.bat        # double-click launcher that opens your HQ
```

## Included templates

| File | What it is |
|---|---|
| `templates/income-ledger.csv` | Date, source, currency, gross, fees, net, status — track money in |
| `templates/expense-ledger.csv` | Date, item, currency, amount, category, note — track money out |
| `templates/project-index.md` | A simple index page to list your projects and their status |

Copy them anywhere, rename them, make them yours. CSV files open in Excel, Google Sheets, or any text editor.

## Privacy first

The bundled `.gitignore` excludes the finance folder, account details, and common personal files from version control by default. Your numbers are yours — if you later put the HQ in git, the sensitive parts stay local unless you deliberately change the rules.

## Make it yours

- Rename the folders — the numbers are just a sorting trick.
- Add a folder per income stream, client, or hobby.
- Pair it with any note app, cloud drive, or backup tool you like. This starter does not lock you into anything.

## License

MIT — free to use, copy, and build on. If it helps you, a ⭐ helps other people find it.

---

## 繁體中文簡介

一鍵喺自己部 Windows 電腦起一個整齊嘅本地工作總部：專案資料夾結構、簡單收支賬本 CSV、常用範本庫，同一個以私隱行先嘅 `.gitignore`。唔使雲端帳號、唔使訂閱，所有嘢都留喺你自己部機。下載後右擊 `setup.ps1` 以 PowerShell 執行就得，可重複執行、唔會覆寫你現有檔案。
