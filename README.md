# Zero-Based Personal Budgeting, Emergency Funds, and Cashflow Tracking (Lập ngân sách cá nhân Zero-Based, quỹ khẩn cấp và quản lý dòng tiền)

> **Category / Danh mục:** Career, Productivity & Creator | **Repository:** `vbc-official/pro-personal-budget-cashflow-planner` | **License:** MIT

- **EN:** Creates a zero-based personal budget, sinking-fund architecture, emergency fund roadmap, and automated cashflow system tailored to fixed or variable income.
- **VI:** **Lập ngân sách cá nhân Zero-Based, quỹ khẩn cấp và quản lý dòng tiền** - Thiết lập ngân sách cá nhân theo phương pháp Zero-Based, cấu trúc quỹ tích lũy mục tiêu, lộ trình quỹ dự phòng khẩn cấp và hệ thống tự động hóa dòng tiền cho thu nhập cố định hoặc biến động.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Zero-Based Personal Budgeting, Emergency Funds, and Cashflow Tracking** (**Lập ngân sách cá nhân Zero-Based, quỹ khẩn cấp và quản lý dòng tiền**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Building a clear monthly budget where every dollar of take-home pay has an intentional job.
- Managing irregular or freelance income with cashflow smoothing and tax reserves.
- Eliminating surprise annual expenses (car maintenance, travel, insurance) using sinking funds.
- Designing a realistic debt payoff and 3-to-6-month emergency fund plan.

**Sample Prompts (EN / VI):**
- *"Use `pro-personal-budget-cashflow-planner` to execute Zero-Based Personal Budgeting, Emergency Funds, and Cashflow Tracking for my current project."*
- *"Áp dụng skill `pro-personal-budget-cashflow-planner` (Lập ngân sách cá nhân Zero-Based, quỹ khẩn cấp và quản lý dòng tiền) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Zero-Based Personal Budgeting, Emergency Funds, and Cashflow Tracking."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Zero-Based Allocation: Income minus Expenses, Savings, and Debt Paydown equals zero before the month begins.
- Pay Yourself First: Automate savings, retirement, and tax transfers on payday rather than saving what is left.
- True Expenses via Sinking Funds: Convert predictable irregular costs into steady monthly line items.
- Simplicity Beats Granularity: 8-12 clear spending categories outperform 50 micro-categories that cause tracking fatigue.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Monthly Net Income** | Take-home pay (or 12-month trailing average/conservative baseline if variable/freelance). |
| **Fixed Essentials & Debt** | Rent/mortgage, utilities, insurance, minimum debt payments, and recurring subscriptions. |
| **Variable & Irregular Expenses** | Groceries, dining, transport, plus annual/semi-annual costs (travel, gifts, repairs). |
| **Savings & Debt Goals** | Current emergency fund balance, high-interest debt balances/APRs, and target savings rate. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Monthly Net Income": "<Take-home pay (or 12-month trailing average/cons>",
  "Fixed Essentials & Debt": "<Rent/mortgage, utilities, insurance, minimum deb>",
  "Variable & Irregular Expenses": "<Groceries, dining, transport, plus annual/semi-a>",
  "Savings & Debt Goals": "<Current emergency fund balance, high-interest de>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Establish Baseline Net Cashflow
  - Calculate reliable monthly net income; for variable earners, set the budget to the lowest 3-month average and route surplus to a buffer account.
  - Categorize all current outflows into Fixed Needs, Variable Wants, Sinking Funds, and Savings/Debt.

### Step 2: Build Zero-Based Monthly Allocation
  - Assign every dollar of baseline income across the categories until Unallocated Balance = $0.
  - Compare Needs/Wants/Savings ratios against benchmark guardrails (e.g., 50/30/20 or custom high-savings targets).

### Step 3: Design Sinking Funds & Emergency Runway
  - List top 4-6 irregular annual expenses, divide each by 12, and create monthly sinking-fund contributions.
  - Set a phased emergency fund target: Starter Buffer ($1,000-$2,000) -> 1 Month Expenses -> 3-6 Months Essential Expenses.

### Step 4: Automate Payday Cashflow Routing
  - Map an automated payday flow: Income Account -> Auto-transfer to High-Yield Savings/Sinking Funds & Investments -> Fixed Bills -> Guilt-Free Spending.
  - Align credit card and utility autopay dates 3-5 days after payday to avoid timing shortfalls.

### Step 5: Set Up a 15-Minute Monthly Cashflow Reset
  - Create a simple month-end reconciliation checklist to roll over sinking funds, cancel unused subscriptions, and adjust next month's caps.
  - Log net worth and emergency fund progress once per month to reinforce positive momentum.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Zero-Based Equation: Net Monthly Income - (Fixed Needs + Variable Spending + Sinking Funds + Debt/Savings) = $0.
- Sinking Fund Formula: Monthly Contribution = (Estimated Annual Cost) / 12.
- Emergency Fund Target: 3 months of essential expenses for dual-income/stable roles; 6+ months for single-income or freelance roles.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Budgeting $0 for dining out or fun, leading to inevitable overspending and abandoning the budget.
- [!] Forgetting annual bills (car registration, holiday gifts, software renewals) and treating them as 'unexpected emergencies'.
- [!] Checking balances daily without separating committed bill money from spendable cash.
- [!] Investing emergency cash in volatile assets instead of liquid, FDIC/NCUA-insured high-yield accounts.

### Verification Checklist
- [ ] Complete Zero-Based Monthly Budget table with category targets and percentages.
- [ ] Sinking Funds schedule with monthly auto-transfer amounts.
- [ ] Payday automation flowchart and emergency fund milestone tracker.
- [ ] 15-minute Monthly Money Check-in checklist.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pro-personal-budget-cashflow-planner.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pro-personal-budget-cashflow-planner` (Windows) or `~/.gemini/config/plugins/pro-personal-budget-cashflow-planner` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pro-personal-budget-cashflow-planner/` into `.agents/skills/pro-personal-budget-cashflow-planner` or `.claude/skills/pro-personal-budget-cashflow-planner`.

### Repository Layout / Cấu trúc tệp
```text
pro-personal-budget-cashflow-planner/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pro-personal-budget-cashflow-planner/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
