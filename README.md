# Windows-Deployment-Lab

![CI](https://github.com/medazizar159-coder/Windows-Deployment-Lab/actions/workflows/ci.yml/badge.svg)

A **safe lab and toolbox for Windows imaging and deployment**: isolated Hyper-V VMs, DISM capture/apply scripts, an unattend template, and a safe-change checklist learned from a real production incident.

```mermaid
flowchart LR
    A[New-LabVM.ps1: isolated VM + checkpoint] --> B[Install + configure reference]
    B --> C[sysprep /generalize /oobe /shutdown]
    C --> D[Boot WinPE]
    D --> E[Capture-Image.ps1: WIM]
    E --> F[Apply-Image.ps1 + bcdboot]
    F --> G[unattend.xml: OOBE, locale, name]
```

## Contents
| Path | Purpose |
|---|---|
| `scripts/New-LabVM.ps1` | Gen 2 Hyper-V VM on a **private** switch, clean checkpoint |
| `scripts/Capture-Image.ps1` | DISM capture with compression and verification |
| `scripts/Apply-Image.ps1` | Apply WIM + `bcdboot` (UEFI), with confirmation |
| `templates/unattend.xml` | Minimal answer file (locale, OOBE, time zone) |
| `docs/SAFE-CHANGE-CHECKLIST.md` | Rules for working near production |

## Reference
| Format | What it is |
|---|---|
| ISO | Bootable installation media image |
| WIM | File-based compressed image, multi-index, serviced offline with DISM |
| VHD/VHDX | Virtual disk; Hyper-V and native boot |

Boot chain (UEFI): firmware -> `bootmgfw.efi` -> BCD -> `winload` -> kernel -> logon.

Handy DISM:
```
dism /Get-WimInfo /WimFile:install.wim
dism /Mount-Image /ImageFile:install.wim /Index:1 /MountDir:C:\mount
dism /Unmount-Image /MountDir:C:\mount /Commit
```

## Lessons learned
1. Sysprep is for **reference images in a VM**, never for production servers.
2. Isolate labs on a private virtual switch and checkpoint before every risky step.
3. VirtualBox and Hyper-V conflict; pick one hypervisor per host.

## Roadmap
Driver injection with DISM · automated Windows Update slipstream · Packer/MDT comparison

## License
MIT
