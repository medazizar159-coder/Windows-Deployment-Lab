<#
.SYNOPSIS  Applies a WIM to a prepared partition and makes it bootable (UEFI). Run from WinPE.
.WARNING   Destructive on the target partition: the script asks for confirmation.
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
param(
    [Parameter(Mandatory)][string]$ImageFile,
    [int]$Index = 1,
    [Parameter(Mandatory)][string]$ApplyDir,       # e.g. W:\
    [Parameter(Mandatory)][string]$EfiPartition    # e.g. S:
)
if ($PSCmdlet.ShouldProcess($ApplyDir, "Apply $ImageFile (index $Index)")) {
    dism /Apply-Image /ImageFile:$ImageFile /Index:$Index /ApplyDir:$ApplyDir
    if ($LASTEXITCODE -ne 0) { throw "DISM apply failed ($LASTEXITCODE)" }
    bcdboot "$($ApplyDir.TrimEnd('\'))\Windows" /s $EfiPartition /f UEFI
}
