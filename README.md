阿杰·库马尔·达什与吉特哈布代码助手合作开发了此设计，仍需进一步研究。
AJAY DASH
🎸 ✈️ ❤️ 😴 😴

<img src="docs/figures/china_flag_waving.gif" alt="Flag of China" width="120">

---
# SQL Server LocalDB & T-SQL Tutorial — Beginner Exercises (SSMS 22 + CLI)

[![SQL Server](https://img.shields.io/badge/Database-SQL%20Server%202025%20LocalDB-red.svg)](How_to.txt)
[![SSMS](https://img.shields.io/badge/Client-SSMS%2022-blue.svg)](How_to.txt)
[![sqlcmd](https://img.shields.io/badge/CLI-go--sqlcmd%201.10%2B-orange.svg)](run_sql.cmd)
[![PowerShell](https://img.shields.io/badge/Runner-PowerShell%20%2F%20CMD-teal.svg)](run_sql.ps1)
[![Live Audio Page](https://img.shields.io/badge/Live%20Page-With%20Sound%20%F0%9F%94%8A-brightgreen.svg)](https://cheajguevara.github.io/SQL_Tutorial/)

<p align="center">
  <a href="https://cheajguevara.github.io/SQL_Tutorial/">
    <img src="https://img.shields.io/badge/%F0%9F%94%8A%20OPEN%20LIVE%20PAGE%20WITH%20SOUND-Click%20Here%20to%20Listen-brightgreen?style=for-the-badge" alt="Open Live Page With Sound" />
  </a>
</p>

This repository provides a clean, beginner-friendly **T-SQL Practice Series** on **SQL Server 2025 LocalDB (`(localdb)\MSSQLLocalDB`)** with step-by-step `.sql` exercises and a zero-friction CLI runner (`run_sql.cmd` / `run_sql.ps1`) so you can practice from PowerShell, Command Prompt, or **SSMS 22**.

---

## Repository Structure

| File | Topic | Description |
| :--- | :--- | :--- |
| **`01_create_database.sql`** | Exercise 1 | Create & select `PracticeDB` (`CREATE DATABASE`, `USE`, `DB_NAME()`). |
| **`02_create_tables.sql`** | Exercise 2 | Create `dbo.Employees` with data types & constraints (`IDENTITY`, `PRIMARY KEY`, `NOT NULL`). |
| **`03_insert_data.sql`** | Exercise 3 | Insert sample employee rows (`INSERT INTO ... VALUES`, multi-row insert). |
| **`04_select_and_filter.sql`** | Exercise 4 | Query, filter, sort, and pattern-match (`SELECT`, `WHERE`, `ORDER BY`, `TOP`, `LIKE`). |
| **`05_update_and_delete.sql`** | Exercise 5 | Safely update & delete rows (`UPDATE ... SET ... WHERE`, `DELETE FROM ... WHERE`). |
| **`06_aggregates_and_group_by.sql`** | Exercise 6 | Summarize data (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING`). |
| **`07_relationships_and_joins.sql`** | Exercise 7 | Create `dbo.Projects` with a `FOREIGN KEY` and combine tables with `INNER JOIN`. |
| **`run_sql.cmd` / `run_sql.ps1`** | CLI Runner | Starts `MSSQLLocalDB`, resolves its active named pipe, and runs `sqlcmd` without `ExecutionPolicy` prompts. |
| **`How_to.txt`** | Setup Guide | Complete Windows setup instructions for LocalDB, SSMS 22, `sqlcmd`, and the exercise checklist. |

---

## Quick Start (PowerShell / Command Prompt)

See [How_to.txt](How_to.txt) for full prerequisite installation steps (SQL Server LocalDB, SSMS 22, and `winget install --id Microsoft.Sqlcmd -e`).

### 1. Run Any Exercise Script
```powershell
.\run_sql.cmd .\01_create_database.sql
.\run_sql.cmd .\02_create_tables.sql
.\run_sql.cmd .\03_insert_data.sql
.\run_sql.cmd .\04_select_and_filter.sql
.\run_sql.cmd .\05_update_and_delete.sql
.\run_sql.cmd .\06_aggregates_and_group_by.sql
.\run_sql.cmd .\07_relationships_and_joins.sql
```

### 2. Run a Quick Inline Query
```powershell
.\run_sql.cmd -Query "SELECT @@VERSION"
```

### 3. Open an Interactive SQL Prompt
```powershell
.\run_sql.cmd
```
*(Type SQL statements followed by `GO`, or `EXIT` to quit.)*

---

<p align="center">
  <img src="docs/figures/guns_and_roses.gif" alt="Guns N' Roses" width="240">
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="docs/figures/china_flag_download_now.gif" alt="Git Download Now" width="320">
</p>
