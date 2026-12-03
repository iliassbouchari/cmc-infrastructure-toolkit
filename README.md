<div align="center">

<picture>
  <source media="(max-width: 600px)" srcset="assets/cmc-banner-mobile.svg">
  <img src="assets/cmc-banner.svg" width="100%" alt="CMC Infrastructure Toolkit. Deployment, administration and support of an 850+ workstation campus.">
</picture>

<img src="https://img.shields.io/badge/POWERSHELL-8%20SCRIPTS-fbefd5?style=for-the-badge&labelColor=7d0000" alt="8 PowerShell scripts">
<img src="https://img.shields.io/badge/ACTIVE%20DIRECTORY-GPO%20DRIVEN-ffd98a?style=for-the-badge&labelColor=7d0000" alt="Active Directory, GPO driven">
<img src="https://img.shields.io/badge/SANITIZED-NO%20REAL%20DATA-fbefd5?style=for-the-badge&labelColor=7d0000" alt="Sanitized, no real data">
<img src="https://img.shields.io/badge/WORKSTATIONS-850%2B-ffd98a?style=for-the-badge&labelColor=7d0000" alt="850+ workstations">
<img src="https://img.shields.io/badge/LICENSE-MIT-fbefd5?style=for-the-badge&labelColor=7d0000" alt="MIT license">
<a href="https://github.com/iliassbouchari"><img src="https://img.shields.io/badge/PROFILE-ILIASSBOUCHARI-ffd98a?style=for-the-badge&labelColor=7d0000" alt="Profile"></a>
<a href="https://iliassbouchari.github.io/"><img src="https://img.shields.io/badge/PORTFOLIO-ILIASSBOUCHARI.GITHUB.IO-fbefd5?style=for-the-badge&labelColor=7d0000" alt="Portfolio"></a>

</div>

---

## About this repo

PowerShell scripts and procedures built during our end-of-studies internship at the
**Cité des Métiers et des Compétences (CMC) Casablanca-Settat** (01 Jan – 24 Jun 2026, Stagiaire Technicien Systèmes & Réseaux):
deployment, administration and support of the systems and network infrastructure:
an 850+ workstation park across 10 training poles, centralized under a single
Active Directory domain with GPO-driven software deployment and hardening.

**Authors:** Iliass Bouchari & Mohamed Zegui, DTS Infrastructure Digitale,
Option Systèmes et Réseaux, class IDOSR201.

The scripts and docs come from the full internship report,
[`Rapport_Stage_CMC.pdf`](Rapport_Stage_CMC.pdf) (French, sanitized). Each script header
names the report chapter and PDF page it comes from. Nothing here goes beyond what the report describes.

## The toolkit at a glance

- 850+ workstations across 10 training poles, centralized under a single Active Directory domain with a 3-level OU tree.
- 8 PowerShell scripts and 5 docs: domain join (about 20 min down to under 3 per PC), GPO software deployment and workstation hardening.

<div align="center">
<picture><source media="(max-width: 600px)" srcset="assets/cmc-terminal-mobile.svg"><img src="assets/cmc-terminal.svg" width="100%" alt="Animated PowerShell terminal running Join-Domain.ps1: DNS set, naming fields entered, machine joined to the domain, time per PC falling from about 20 minutes to under 3 minutes."></picture>
</div>

### Visual walkthrough

<picture>
  <source media="(prefers-reduced-motion: reduce) and (max-width: 640px)" srcset="assets/wabi-motion/domain-join-flow-static-mobile.svg">
  <source media="(prefers-reduced-motion: reduce)" srcset="assets/wabi-motion/domain-join-flow-static.svg">
  <source media="(max-width: 640px)" srcset="assets/wabi-motion/domain-join-flow-mobile.svg">
  <img src="assets/wabi-motion/domain-join-flow.svg" width="100%" alt="An abstract four-stage diagram shows DNS, naming, domain join and OU placement. The original WABI character types the domain-join command.">
</picture>

<details>
<summary>Two more visual guides</summary>

<picture>
  <source media="(prefers-reduced-motion: reduce) and (max-width: 640px)" srcset="assets/wabi-motion/gpo-scope-static-mobile.svg">
  <source media="(prefers-reduced-motion: reduce)" srcset="assets/wabi-motion/gpo-scope-static.svg">
  <source media="(max-width: 640px)" srcset="assets/wabi-motion/gpo-scope-mobile.svg">
  <img src="assets/wabi-motion/gpo-scope.svg" width="100%" alt="A simplified GPO tree branches from a domain to example OUs and room groups. The original WABI character points out the ou branches.">
</picture>

<picture>
  <source media="(prefers-reduced-motion: reduce) and (max-width: 640px)" srcset="assets/wabi-motion/rollout-checklist-static-mobile.svg">
  <source media="(prefers-reduced-motion: reduce)" srcset="assets/wabi-motion/rollout-checklist-static.svg">
  <source media="(max-width: 640px)" srcset="assets/wabi-motion/rollout-checklist-mobile.svg">
  <img src="assets/wabi-motion/rollout-checklist.svg" width="100%" alt="A three-stage checklist highlights lab piloting, checking policy and logs, and recording the outcome. The original WABI character checks and gives a thumbs-up.">
</picture>

</details>

## Repo map

| Path | What is in it |
|---|---|
| `scripts/` | The eight documented scripts, one job each, each header naming its report chapter |
| `scripts/ad-deployment/` | The GPO deployment payloads and per-application installers as they were used on the ground (Office 2016, Office 365 removal, GNS3, Packet Tracer, Postman, Power BI, Python, VMware, VS Code, XAMPP, npcap) |
| `docs/` | Five documents: AD architecture, naming convention, GPO inventory, boot repair, helpdesk |
| `assets/` | The animated banners and diagrams used on this page (desktop and mobile variants) |
| `Rapport_Stage_CMC.pdf` | The internship report, French, as submitted and sanitized |
| `LICENSE` | MIT |

## What's inside

### Scripts (`scripts/`)

| Script | What it does | Report chapter |
|--------|--------------|----------------|
| [`Join-Domain.ps1`](scripts/Join-Domain.ps1) | USB-run domain join: sets DNS to the DC, asks for the naming fields, renames the PC and joins the domain directly into the right OU. Pole is typed at the prompt; the report's pole codes are DIA, LSS, GES, ART, AGR, THR (see header). Cut per-machine setup from about 20 min to under 3 min. | 4.1 and annex A.1 |
| [`Deploy-App.ps1`](scripts/Deploy-App.ps1) | Silent EXE deployment through a GPO startup script, with presence check, log and public-desktop shortcut (GNS3 example). The silent arguments for GNS3, Packet Tracer, Postman, Power BI, Python, VMware, VS Code and XAMPP are in the header. | 4.2.2 |
| [`Remove-Office365.ps1`](scripts/Remove-Office365.ps1) | Click-to-Run Office 365 removal in 4 phases (services, ODT uninstall, Appx leftovers, registry). | 4.3 |
| [`AdvancedStartup.ps1`](scripts/AdvancedStartup.ps1) | Disables WinRE entry points, countering the `utilman.exe` to `cmd.exe` SYSTEM-prompt attack. AdvancedStartup was rebuilt from report text, no code block in the report. Hibernate setting omitted because it was not in the report (no value given). | 4.4.1 and 2.3.3 |
| [`Manage-LocalUsers.ps1`](scripts/Manage-LocalUsers.ps1) | Idempotent local-account hygiene: creates the technical admin account and removes unauthorized local users, with event log entries. | 4.4.2 |
| [`Set-HPBiosPassword.ps1`](scripts/Set-HPBiosPassword.ps1) | Sets the BIOS admin password on HP machines with HP BiosConfigUtility64, GPO-deployable. | 4.4.3 |
| [`Enable-PsExecSharing.ps1`](scripts/Enable-PsExecSharing.ps1) | Enables remote administration: SMB service, firewall ports 445 and 135, `LocalAccountTokenFilterPolicy`. | 4.4.4 |
| [`Profile-Cleanup.ps1`](scripts/Profile-Cleanup.ps1) | Removes local profiles inactive for 30+ days (protecting admin accounts) and reports the size freed. | 4.4.5 |

### Documentation (`docs/`)

- [`ad-architecture.md`](docs/ad-architecture.md): domain and DNS, OU tree, poles, software matrix per pole
- [`naming-convention.md`](docs/naming-convention.md): the 10-character workstation naming charter
- [`gpo-inventory.md`](docs/gpo-inventory.md): every deployed GPO with purpose and target OU, plus the silent install arguments
- [`boot-repair.md`](docs/boot-repair.md): Hiren's Boot CD PE boot repair, BIOS lock bypass, utilman swap countermeasures
- [`helpdesk.md`](docs/helpdesk.md): printers, audiovisual, common incidents, FortiGate introduction

## Infrastructure

- Perimeter on a FortiGate firewall, behind a Cisco core and switches that serve the training poles.
- Active Directory with GPO deployment. The topology picture below is a general diagram: Wazuh, Zabbix and Proxmox on it are lab / future items, not CMC work described in the report. WSUS is only listed in the report as a future improvement.

<div align="center">
<picture><source media="(max-width: 600px)" srcset="assets/cmc-network-mobile.svg"><img src="assets/cmc-network.svg" width="100%" alt="Animated network topology: Internet, FortiGate, Cisco core, Active Directory, switches and the 10 training poles. Wazuh, Zabbix and Proxmox on the picture are lab or future items, not CMC work."></picture>
</div>

## Tech stack

<div align="center">
<img src="assets/cmc-stack.svg" width="100%" alt="General skills picture. Used at CMC: Windows Server, Active Directory, GPO, PowerShell, FortiGate, Cisco.">
</div>

Used at CMC: Windows Server, Active Directory, GPO, PowerShell, Fortinet FortiGate, Cisco. The picture above shows my wider skills; items on it that are not in this list (for example Proxmox, Wazuh, Zabbix, Docker) are lab or future, not CMC work.

## How to test safely

- Test only in a lab VM (or a throwaway test machine). Never run these scripts on a production machine first.
- Scripts that change the system need an elevated PowerShell (run as administrator). Each header says so.
- Scripts that change or delete things (domain join, Office removal, local users, profiles, BIOS, WinRE, firewall) are marked LAB-ONLY in their header.
- Every script supports `-WhatIf`, so you can see what it would do before it does it:

```powershell
.\scripts\Profile-Cleanup.ps1 -WhatIf
```

- `-WhatIf` covers PowerShell cmdlets. The two external tools (`reagentc.exe` and the HP BIOS utility) are guarded by the same switch in the script.
- Replace the placeholders (`domain.local`, `192.0.2.10`, `SRV-DC01`, `TECH_ADMIN`) with your lab values first, and type passwords at the prompts only.

## Provenance and sanitization

> **What is real code and what is reconstructed.** In the report, only `Join-Domain.ps1` has its full code (Annex A.1). The other scripts are reconstructed from report text and snippets, and say so in their headers. Test them in a lab before any real use.

> **Note on the PDF.** Rapport_Stage_CMC.pdf is a sanitized copy of the report as submitted. It says 650 workstations and names supervisors. Repo text uses the corrected 850+ workstations, confirmed by the author on 27 Nov 2026. The PDF was left unchanged on purpose.

> **Sanitized for publication.** Every real identifier has been replaced by a
> placeholder. Adapt them to your own environment before use.
>
> | Real data | Placeholder |
> |-----------|-------------|
> | Domain name | `domain.local` |
> | Domain controller IP | `192.0.2.10` (TEST-NET-1) |
> | Server hostname | `SRV-DC01` |
> | Account names | `TECH_ADMIN` |
> | Passwords | interactive prompts only, never a hardcoded value |

## Highlights of the work

- Designed the AD architecture: single domain, 3-level OU tree (administration /
  poles / rooms) enabling per-pole GPO targeting.
- Automated workstation onboarding from ~20 minutes to under 3 minutes per machine.
- Deployed software to 850+ machines by GPO (native MSI + PowerShell for EXE). MSI and printer GPO steps have no code in the report: see [`docs/helpdesk.md`](docs/helpdesk.md#procedures-with-no-code-in-the-report).
- Hardened the park against a password-reset attack actively exploited by students
  (WinRE + utilman.exe swap) with script + GPO + NTFS ACLs.
- Day-to-day helpdesk: network printers, AV equipment, domain incidents
  (secure-channel resets with `netdom resetpwd`, documented from report text in [`docs/helpdesk.md`](docs/helpdesk.md#procedures-with-no-code-in-the-report); permissions).
- Introduction to perimeter security on the site's Fortinet FortiGate firewall
  (policies, logs, dashboard).

## License

[MIT](LICENSE)

## Other repos

[CSCN S5 timetable](https://github.com/iliassbouchari/cscn) · [cv-v2 portfolio](https://github.com/iliassbouchari/cv-v2) · [Online CV](https://github.com/iliassbouchari/iliassbouchari.github.io) · [Profile](https://github.com/iliassbouchari)

---

<div align="center">

<a href="https://github.com/iliassbouchari"><img src="https://img.shields.io/badge/MORE%20WORK-GITHUB.COM%2FILIASSBOUCHARI-fbefd5?style=for-the-badge&labelColor=7d0000" alt="More work on my profile"></a>

</div>
