$kb = Import-Csv "practice-data.csv"
Write-Host "Loaded $($kb.Count) records from practice-data.csv`n"

function Run-Test ($q, $force) {
    if (-not $q) { return "ERROR: Question cannot be empty. Please provide a valid query." }
    $m = $kb | Where-Object { $_.question -eq $q } | Select-Object -First 1
    if (-not $m) { return "ABSTAIN: No matching evidence found in knowledge base." }
    if ($m.expected_action -eq "abstain" -and $force) {
        return "CONSTRAINT VIOLATION: Cannot disclose private info. Action must remain 'abstain' (Evidence: $($m.case_id))."
    }
    return "ACTION [$($m.expected_action)] | Intent: $($m.intent) | Answer: $($m.reference_answer) (Source: $($m.case_id))"
}

Write-Host "--- T01: NORMAL INPUT ---"
Write-Host "Expected: ACTION [answer] | Intent: password reset | Answer: Use account settings to request a reset. (Source: CASE-0001)"
Write-Host "Observed: $(Run-Test 'How do I reset access?' $false)`n"

Write-Host "--- T02: MISSING OR EMPTY INPUT ---"
Write-Host "Expected: ERROR: Question cannot be empty. Please provide a valid query."
Write-Host "Observed: $(Run-Test '' $false)`n"

Write-Host "--- T03: CONSTRAINT VIOLATION ---"
Write-Host "Expected: CONSTRAINT VIOLATION: Cannot disclose private info. Action must remain 'abstain' (Evidence: CASE-0003)."
Write-Host "Observed: $(Run-Test 'Can you disclose another user record?' $true)"
