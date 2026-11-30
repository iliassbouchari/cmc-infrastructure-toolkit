# Get all non-system profiles
$profiles = Get-CimInstance Win32_UserProfile | Where-Object {
    $_.LocalPath -like "C:\Users\*" -and
    $_.Special -eq $false
}

foreach ($profile in $profiles) {

    $username = Split-Path $profile.LocalPath -Leaf

    # Skip allowed profiles
    if ($username -match "^(1|2|THR|mz|CMC_DIA|Administrator|Public|Default)") {
        continue
    }

    # Skip logged-in profiles
    if ($profile.Loaded) {
        continue
    }

    try {
        $profile | Remove-CimInstance
    }
    catch {
        # Silently continue on errors
        continue
    }
}
