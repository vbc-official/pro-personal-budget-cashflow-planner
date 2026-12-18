#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="484"
SKILL_SLUG="pro-personal-budget-cashflow-planner"
REPO_URL="https://github.com/vbc-official/pro-personal-budget-cashflow-planner.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Monthly Net Income" "Take-home pay (or 12-month trailing average/conservative baseline if variable/freelance)."
  printf '  - %s: %s\n' "Fixed Essentials & Debt" "Rent/mortgage, utilities, insurance, minimum debt payments, and recurring subscriptions."
  printf '  - %s: %s\n' "Variable & Irregular Expenses" "Groceries, dining, transport, plus annual/semi-annual costs (travel, gifts, repairs)."
  printf '  - %s: %s\n' "Savings & Debt Goals" "Current emergency fund balance, high-interest debt balances/APRs, and target savings rate."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Complete Zero-Based Monthly Budget table with category targets and percentages."
  printf '%s\n' "2. [ ] Sinking Funds schedule with monthly auto-transfer amounts."
  printf '%s\n' "3. [ ] Payday automation flowchart and emergency fund milestone tracker."
  printf '%s\n' "4. [ ] 15-minute Monthly Money Check-in checklist."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Establish Baseline Net Cashflow"
  printf '   - %s\n' "Calculate reliable monthly net income; for variable earners, set the budget to the lowest 3-month average and route surplus to a buffer account."
  printf '   - %s\n' "Categorize all current outflows into Fixed Needs, Variable Wants, Sinking Funds, and Savings/Debt."
  printf '%s\n' "2. Build Zero-Based Monthly Allocation"
  printf '   - %s\n' "Assign every dollar of baseline income across the categories until Unallocated Balance = $0."
  printf '   - %s\n' "Compare Needs/Wants/Savings ratios against benchmark guardrails (e.g., 50/30/20 or custom high-savings targets)."
  printf '%s\n' "3. Design Sinking Funds & Emergency Runway"
  printf '   - %s\n' "List top 4-6 irregular annual expenses, divide each by 12, and create monthly sinking-fund contributions."
  printf '   - %s\n' "Set a phased emergency fund target: Starter Buffer ($1,000-$2,000) -> 1 Month Expenses -> 3-6 Months Essential Expenses."
  printf '%s\n' "4. Automate Payday Cashflow Routing"
  printf '   - %s\n' "Map an automated payday flow: Income Account -> Auto-transfer to High-Yield Savings/Sinking Funds & Investments -> Fixed Bills -> Guilt-Free Spending."
  printf '   - %s\n' "Align credit card and utility autopay dates 3-5 days after payday to avoid timing shortfalls."
  printf '%s\n' "5. Set Up a 15-Minute Monthly Cashflow Reset"
  printf '   - %s\n' "Create a simple month-end reconciliation checklist to roll over sinking funds, cancel unused subscriptions, and adjust next month's caps."
  printf '   - %s\n' "Log net worth and emergency fund progress once per month to reinforce positive momentum."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Zero-Based Equation: Net Monthly Income - (Fixed Needs + Variable Spending + Sinking Funds + Debt/Savings) = $0."
  printf '  * %s\n' "Sinking Fund Formula: Monthly Contribution = (Estimated Annual Cost) / 12."
  printf '  * %s\n' "Emergency Fund Target: 3 months of essential expenses for dual-income/stable roles; 6+ months for single-income or freelance roles."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
