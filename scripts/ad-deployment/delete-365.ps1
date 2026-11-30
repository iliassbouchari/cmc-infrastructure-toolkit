$services = "ClickToRunSvc","OfficeClickToRun","ose"
foreach ($svc in $services) {
    Get-Service $svc -ErrorAction SilentlyContinue | Where-Object {$_.Status -ne "Stopped"} | Stop-Service -Force
}

# -------------------------
# Uninstall via Click-to-Run
# -------------------------
$ctr = "C:\Program Files\Common Files\Microsoft Shared\ClickToRun\OfficeClickToRun.exe"

if (Test-Path $ctr) {
    Write-Host "Removing Microsoft 365..."
    Start-Process $ctr -ArgumentList "scenario=install scenariosubtype=ARP sourcetype=None productstoremove=All displaylevel=False" -Wait

    Write-Host "Removing standalone OneNote..."
    Start-Process $ctr -ArgumentList "scenario=install scenariosubtype=ARP sourcetype=None productstoremove=OneNoteFreeRetail displaylevel=False" -Wait
}

# -------------------------
# Remove OneNote Store app
# -------------------------
Write-Host "Removing OneNote Store app..."
Get-AppxPackage *OneNote* -AllUsers | Remove-AppxPackage -ErrorAction SilentlyContinue
Get-AppxProvisionedPackage -Online | Where-Object {$_.DisplayName -like "*OneNote*"} | Remove-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue

# -------------------------
# Kill remaining Office processes
# -------------------------
Get-Process | Where-Object {
    $_.Name -like "*Office*" -or
    $_.Name -like "*WinWord*" -or
    $_.Name -like "*Excel*" -or
    $_.Name -like "*PowerPnt*" -or
    $_.Name -like "*OneNote*"
} | Stop-Process -Force -ErrorAction SilentlyContinue

# -------------------------
# Remove leftover folders (SAFE PATHS ONLY)
# -------------------------
$paths = @(
    "C:\Program Files\Microsoft Office",
    "C:\Program Files (x86)\Microsoft Office",
    "C:\Program Files\Common Files\Microsoft Shared\ClickToRun",
    "$env:LOCALAPPDATA\Microsoft\Office",
    "$env:APPDATA\Microsoft\Office"
)

foreach ($p in $paths) {
    if (Test-Path $p) {
        Remove-Item -Recurse -Force -Path $p -ErrorAction SilentlyContinue
    }
}

# -------------------------
# Clean registry (SAFE KEYS ONLY)
# -------------------------
$regPaths = @(
    "HKLM:\SOFTWARE\Microsoft\Office",
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Office",
    "HKCU:\Software\Microsoft\Office"
)

foreach ($r in $regPaths) {
    if (Test-Path $r) {
        Remove-Item -Recurse -Force -Path $r -ErrorAction SilentlyContinue
    }
}

# -------------------------
# Clean ARP entries (SAFE FILTER)
#$disp -like "*Microsoft Office*" -or
# -------------------------
$arpPaths = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall",
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall"
)

foreach ($arp in $arpPaths) {
    Get-ChildItem $arp | ForEach-Object {
        $disp = (Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue).DisplayName

        if (
            $disp -like "*Microsoft 365*" -or
            $disp -like "*OneNote*"
        ) {
            Remove-Item $_.PSPath -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}
