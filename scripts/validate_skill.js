#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
