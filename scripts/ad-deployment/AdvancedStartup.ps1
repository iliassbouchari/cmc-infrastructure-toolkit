$Log = "C:\WinRE.txt"
$StateFile = "C:\WinRE_state.txt"

# ---- WAIT UNTIL BOOT IS COMPLETE ----
$MinimumUptimeMinutes = 3

do {
    $Uptime = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
    $UptimeMinutes = ((Get-Date) - $Uptime).TotalMinutes
    Start-Sleep -Seconds 10
} until ($UptimeMinutes -ge $MinimumUptimeMinutes)

# ---- FUNCTION TO GET WINRE STATE (Language Independent) ----
function Get-WinREState {
    $info = reagentc /info 2>&1
    $line = $info | Select-String -Pattern "WinRE"
    
    if ($line -match "Enabled") { return "Enabled" }
    elseif ($line -match "Disabled") { return "Disabled" }
    else { return "Unknown" }
}

# ---- SCRIPT START ----
"==============================" | Out-File $Log -Append
"Computer: $env:COMPUTERNAME" | Out-File $Log -Append
"Time: $(Get-Date)" | Out-File $Log -Append

$CurrentState = Get-WinREState

# Read previous state
if (Test-Path $StateFile) {
    $PreviousState = Get-Content $StateFile
} else {
    $PreviousState = "NotRecorded"
}

"Previous State: $PreviousState" | Out-File $Log -Append
"Current State : $CurrentState"  | Out-File $Log -Append

# If state changed, log it
if ($CurrentState -ne $PreviousState) {
    "STATE CHANGE DETECTED!" | Out-File $Log -Append
    
    if ($CurrentState -eq "Enabled") {
        "Disabling WinRE..." | Out-File $Log -Append
        reagentc /disable 2>&1 | Out-File $Log -Append
        $CurrentState = Get-WinREState
        "New State After Disable: $CurrentState" | Out-File $Log -Append
    }

    # Save new state
    $CurrentState | Out-File $StateFile -Force
}
else {
    "No change detected." | Out-File $Log -Append
}

"Script end: $(Get-Date)" | Out-File $Log -Append
