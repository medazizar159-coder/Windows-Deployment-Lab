<#
.SYNOPSIS  Creates a Hyper-V Generation 2 lab VM from an ISO and takes a clean checkpoint.
.NOTE      Run on a Hyper-V host. Everything risky (Sysprep, GPO tests, DC changes) is tested here first.
#>
param(
    [Parameter(Mandatory)][string]$Name,
    [Parameter(Mandatory)][string]$IsoPath,
    [string]$VmRoot = "D:\HyperV",
    [int64]$MemoryGB = 4,
    [int64]$DiskGB = 60,
    [string]$Switch = "LabSwitch"
)
if (-not (Get-VMSwitch -Name $Switch -ErrorAction SilentlyContinue)) {
    New-VMSwitch -Name $Switch -SwitchType Private | Out-Null     # isolated: cannot touch production
}
$vhd = Join-Path $VmRoot "$Name\$Name.vhdx"
New-Item -ItemType Directory -Path (Split-Path $vhd) -Force | Out-Null
New-VHD -Path $vhd -SizeBytes ($DiskGB * 1GB) -Dynamic | Out-Null
$vm = New-VM -Name $Name -Generation 2 -MemoryStartupBytes ($MemoryGB * 1GB) -VHDPath $vhd -SwitchName $Switch
Set-VMProcessor $vm -Count 2
Add-VMDvdDrive -VM $vm -Path $IsoPath
$dvd = Get-VMDvdDrive -VM $vm
Set-VMFirmware -VM $vm -FirstBootDevice $dvd
Checkpoint-VM -VM $vm -SnapshotName "00-clean-before-install"
Write-Output "VM '$Name' created on isolated switch '$Switch' with checkpoint '00-clean-before-install'."
