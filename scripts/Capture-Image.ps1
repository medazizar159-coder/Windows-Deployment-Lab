<#
.SYNOPSIS  Captures a generalized Windows partition into a WIM (run from WinPE, after Sysprep).
#>
param(
    [Parameter(Mandatory)][string]$CaptureDir,     # e.g. C:\
    [Parameter(Mandatory)][string]$ImageFile,      # e.g. D:\images\ref-win10.wim
    [string]$Name = "Reference image"
)
if (-not (Test-Path $CaptureDir)) { throw "Capture directory not found: $CaptureDir" }
dism /Capture-Image /ImageFile:$ImageFile /CaptureDir:$CaptureDir /Name:"$Name" /Compress:max /Verify
if ($LASTEXITCODE -ne 0) { throw "DISM capture failed ($LASTEXITCODE)" }
dism /Get-WimInfo /WimFile:$ImageFile
