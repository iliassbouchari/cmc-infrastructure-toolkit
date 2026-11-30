$
$BiosPasswordSecure = Read-Host "Enter BIOS password" -AsSecureString
$BiosPassword = [System.Net.NetworkCredential]::new("", $BiosPasswordSecure).Password
$BCU = "\\SRV-DC01\Installers\BiosConfigUtility64.exe"

Start-Process `
    -FilePath $$BCU `
    -ArgumentList "/npwd:`"$BiosPassword`"" `
    -Wait `
    -NoNewWindow




#$BCU = "\\SRV-DC01\Installers\BiosConfigUtility64.exe"

# Sets the entered password as the BIOS password on a machine that currently has NO password.
#Start-Process -FilePath $BCU -ArgumentList '/npwd:"$BiosPassword"' -Wait -NoNewWindow
