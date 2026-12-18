#!/usr/bin/env python3
"""Python runner and input validator for pro-personal-budget-cashflow-planner."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "484",
  "slug": "pro-personal-budget-cashflow-planner",
  "title": "Zero-Based Personal Budgeting, Emergency Funds, and Cashflow Tracking",
  "description": "Creates a zero-based personal budget, sinking-fund architecture, emergency fund roadmap, and automated cashflow system tailored to fixed or variable income.",
  "category": "Career, Productivity & Creator",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Monthly Net Income",
      "detail": "Take-home pay (or 12-month trailing average/conservative baseline if variable/freelance)."
    },
    {
      "field": "Fixed Essentials & Debt",
      "detail": "Rent/mortgage, utilities, insurance, minimum debt payments, and recurring subscriptions."
    },
    {
      "field": "Variable & Irregular Expenses",
      "detail": "Groceries, dining, transport, plus annual/semi-annual costs (travel, gifts, repairs)."
    },
    {
      "field": "Savings & Debt Goals",
      "detail": "Current emergency fund balance, high-interest debt balances/APRs, and target savings rate."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Establish Baseline Net Cashflow",
      "actions": [
        "Calculate reliable monthly net income; for variable earners, set the budget to the lowest 3-month average and route surplus to a buffer account.",
        "Categorize all current outflows into Fixed Needs, Variable Wants, Sinking Funds, and Savings/Debt."
      ]
    },
    {
      "stepTitle": "Build Zero-Based Monthly Allocation",
      "actions": [
        "Assign every dollar of baseline income across the categories until Unallocated Balance = $0.",
        "Compare Needs/Wants/Savings ratios against benchmark guardrails (e.g., 50/30/20 or custom high-savings targets)."
      ]
    },
    {
      "stepTitle": "Design Sinking Funds & Emergency Runway",
      "actions": [
        "List top 4-6 irregular annual expenses, divide each by 12, and create monthly sinking-fund contributions.",
        "Set a phased emergency fund target: Starter Buffer ($1,000-$2,000) -> 1 Month Expenses -> 3-6 Months Essential Expenses."
      ]
    },
    {
      "stepTitle": "Automate Payday Cashflow Routing",
      "actions": [
        "Map an automated payday flow: Income Account -> Auto-transfer to High-Yield Savings/Sinking Funds & Investments -> Fixed Bills -> Guilt-Free Spending.",
        "Align credit card and utility autopay dates 3-5 days after payday to avoid timing shortfalls."
      ]
    },
    {
      "stepTitle": "Set Up a 15-Minute Monthly Cashflow Reset",
      "actions": [
        "Create a simple month-end reconciliation checklist to roll over sinking funds, cancel unused subscriptions, and adjust next month's caps.",
        "Log net worth and emergency fund progress once per month to reinforce positive momentum."
      ]
    }
  ],
  "rules": [
    "Zero-Based Equation: Net Monthly Income - (Fixed Needs + Variable Spending + Sinking Funds + Debt/Savings) = $0.",
    "Sinking Fund Formula: Monthly Contribution = (Estimated Annual Cost) / 12.",
    "Emergency Fund Target: 3 months of essential expenses for dual-income/stable roles; 6+ months for single-income or freelance roles."
  ],
  "pitfalls": [
    "Budgeting $0 for dining out or fun, leading to inevitable overspending and abandoning the budget.",
    "Forgetting annual bills (car registration, holiday gifts, software renewals) and treating them as 'unexpected emergencies'.",
    "Checking balances daily without separating committed bill money from spendable cash.",
    "Investing emergency cash in volatile assets instead of liquid, FDIC/NCUA-insured high-yield accounts."
  ],
  "checklist": [
    "Complete Zero-Based Monthly Budget table with category targets and percentages.",
    "Sinking Funds schedule with monthly auto-transfer amounts.",
    "Payday automation flowchart and emergency fund milestone tracker.",
    "15-minute Monthly Money Check-in checklist."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
