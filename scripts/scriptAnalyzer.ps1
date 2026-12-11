<#
	.SYNOPSIS
	Installs and runs the PSScriptAnalyzer module to verfiy the other scripts
#>
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$moduleVersion = "1.25.0"

#Install and import Module
$installedVersion = Get-installedModule -Name PSScriptAnalyzer -RequiredVersion $moduleVersion -ErrorAction SilentlyContinue
if(-not $installedVersion){
	Install-Module PSScriptAnalyzer -RequiredVersion $moduleVersion -Force
}
Import-Module -Name PSScriptAnalyzer -RequiredVersion $moduleVersion

$results = @(Invoke-ScriptAnalyzer -Path $PSScriptRoot)
$results | Out-Host

$issues = @($results | Where-Object { $_.Severity -in 'Error', 'Warning' })
if($issues.Count -gt 0){
	throw "PSScriptAnalyzer found $($issues.Count) error(s) or warning(s)."
}
