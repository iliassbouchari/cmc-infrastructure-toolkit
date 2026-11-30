# Configure Core Services
Set-Service -Name "LanmanServer" -StartupType Automatic
Start-Service "LanmanServer"

Set-Service -Name "RemoteRegistry" -StartupType Automatic
Start-Service "RemoteRegistry"

# Configure SMB Server
Set-SmbServerConfiguration -AutoShareServer $true -AutoShareWorkstation $true -EnableSMB1Protocol $false -Force

# Enable File and Printer Sharing Firewall Rules
Set-NetFirewallRule -DisplayGroup "File and Printer Sharing" -Enabled True

# Enable Remote Management Firewall Rules
Set-NetFirewallRule -DisplayGroup "Remote Service Management" -Enabled True
Set-NetFirewallRule -DisplayGroup "Remote Event Log Management" -Enabled True
Set-NetFirewallRule -DisplayGroup "Windows Management Instrumentation (WMI)" -Enabled True

# Add explicit firewall rules for PsExec ports
New-NetFirewallRule -DisplayName "Allow SMB 445" -Direction Inbound -Protocol TCP -LocalPort 445 -Action Allow -Profile Any -ErrorAction SilentlyContinue
New-NetFirewallRule -DisplayName "Allow RPC 135" -Direction Inbound -Protocol TCP -LocalPort 135 -Action Allow -Profile Any -ErrorAction SilentlyContinue

# Configure UAC Remote Restriction for local admin usage (LocalAccountTokenFilterPolicy)
New-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" `
                 -Name "LocalAccountTokenFilterPolicy" `
                 -Value 1 -PropertyType DWord -Force -ErrorAction SilentlyContinue
