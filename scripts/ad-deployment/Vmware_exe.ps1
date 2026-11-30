# Exit if already installed
if (Test-Path "C:\Program Files (x86)\VMware\VMware Workstation\vmware.exe") {
    exit 0
}

# Installer path
$InstallerPath = "\\SRV-DC01\Installers\VMware-workstation-full-17.6.4-24832109.exe"

# Run silently
Start-Process -FilePath $InstallerPath `
    -ArgumentList '/s /v"/qn EULAS_AGREED=1 AUTOSOFTWAREUPDATE=0 DATACOLLECTION=0 REBOOT=ReallySuppress"' `
    -Wait
