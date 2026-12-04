[CmdletBinding()]
param(
    [ValidateSet('pwsh', 'powershell')]
    [string] $Shell = 'pwsh'
)

$ErrorActionPreference = 'Stop'

if ($Shell -eq 'powershell') {
    # NOTE: Installing PSResourceGet 1.2 can fail without -SkipPublisherCheck.
    Install-Module -Name Microsoft.PowerShell.PSResourceGet -Force -Scope CurrentUser -Repository PSGallery -SkipPublisherCheck
}

# NOTE: Initialize the repository store before Set-PSResourceRepository reads it on a fresh runner.
Get-PSResourceRepository -Name PSGallery
Set-PSResourceRepository -Name PSGallery -Trusted -ApiVersion V2
