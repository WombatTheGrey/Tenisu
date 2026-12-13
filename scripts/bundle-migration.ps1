<#
	.SYNOPSIS
	Creates an EntityFramework migration bundle without rebuilding
#>
[CmdletBinding()]
param(
	[Parameter(Mandatory)][String] $InfraProject,
	[Parameter(Mandatory)][String] $StartupProject,
	[String] $ArtifactsDirectory = 'artifacts',
	[String] $BundleDirectoryName = 'efbundle'
)

$commonScriptPath = Join-Path $PsScriptRoot 'common.ps1'
Write-Host "Dot-sourcing $commonScriptPath"
. $commonScriptPath


$outputDirectory = ConvertTo-AbsolutePath (Join-Path $ArtifactsDirectory $BundleDirectoryName)
if(Test-Path $outputDirectory){
	Write-Host "An existing folder was found at $outputDirectory. Deleting it" -ForegroundColor Yellow
	Remove-Item $outputDirectory -Force -Recurse
}
New-Item -ItemType Directory -Path $outputDirectory | Out-Null

$bundlePath = Join-Path $outputDirectory 'efbundle.exe'
$infraProjectPath = ConvertTo-AbsolutePath $InfraProject
$startupProjectPath = ConvertTo-AbsolutePath $StartupProject

Invoke-Native -Title 'Generating migration bundle' -Command {
	dotnet ef migrations bundle `
		--project $infraProjectPath `
		--startup-project $startupProjectPath `
		--no-build `
		--configuration Release `
		--self-contained `
		--target-runtime win-x64 `
		--output $bundlePath `
		--force `
		--verbose
}

Write-Host ''
Write-Host "Bundle created at $bundlePath" -ForegroundColor Green
