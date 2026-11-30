$AllowedUser = "CMC_DIA"
$SecurePassword = Read-Host "Enter password for $AllowedUser" -AsSecureString

$LocalUsers = Get-LocalUser | Where-Object {
    $_.Enabled -eq $true -and
    $_.SID -notlike "*-500"
}

foreach ($User in $LocalUsers) {
    if ($User.Name -ne $AllowedUser) {
        Remove-LocalUser -Name $User.Name -ErrorAction SilentlyContinue
    }
}

if (-not (Get-LocalUser -Name $AllowedUser -ErrorAction SilentlyContinue)) {
    New-LocalUser `
        -Name $AllowedUser `
        -Password $SecurePassword `
        -FullName "CMC" `
        -Description "Local Admin" `
        -PasswordNeverExpires
}

# Ensure password never expires
Set-LocalUser -Name $AllowedUser -PasswordNeverExpires $true

$AdminGroup = Get-LocalGroup -SID "S-1-5-32-544"

if (-not (Get-LocalGroupMember -Group $AdminGroup -Member $AllowedUser -ErrorAction SilentlyContinue)) {
    Add-LocalGroupMember -Group $AdminGroup -Member $AllowedUser
}

Set-LocalUser -Name $AllowedUser -Password $SecurePassword
