<#
.SYNOPSIS
PowerShell runner for standalone skill repository pro-personal-budget-cashflow-planner.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pro-personal-budget-cashflow-planner'
)

$ErrorActionPreference = 'Stop'
$SkillId = '484'
$SkillSlug = 'pro-personal-budget-cashflow-planner'
$RepoUrl = 'https://github.com/vbc-official/pro-personal-budget-cashflow-planner.git'

$RequiredInputs = @(
    @{ Field = 'Monthly Net Income'; Detail = 'Take-home pay (or 12-month trailing average/conservative baseline if variable/freelance).' },
    @{ Field = 'Fixed Essentials & Debt'; Detail = 'Rent/mortgage, utilities, insurance, minimum debt payments, and recurring subscriptions.' },
    @{ Field = 'Variable & Irregular Expenses'; Detail = 'Groceries, dining, transport, plus annual/semi-annual costs (travel, gifts, repairs).' },
    @{ Field = 'Savings & Debt Goals'; Detail = 'Current emergency fund balance, high-interest debt balances/APRs, and target savings rate.' }
)
$Checklist = @(
    'Complete Zero-Based Monthly Budget table with category targets and percentages.',
    'Sinking Funds schedule with monthly auto-transfer amounts.',
    'Payday automation flowchart and emergency fund milestone tracker.',
    '15-minute Monthly Money Check-in checklist.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Zero-Based Personal Budgeting, Emergency Funds, and Cashflow Tracking'
            Category = 'Career, Productivity & Creator'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
