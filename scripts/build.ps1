<#
	.SYNOPSIS
	Builds the a solution and produces the artifacts
#>
[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSReviewUnusedParameter', 'VersionSuffix', Justification = 'False positif')]
[CmdletBinding()]
param(
	[Parameter(Mandatory)][String] $SolutionName,
	[String] $ArtifactsDirectory= 'artifacts',
	[String] $VersionSuffix = 'untagged'
)

$commonScriptPath = Join-Path $PsScriptRoot "common.ps1"
Write-Host "Dot-sourcing $commonScriptPath"
. $commonScriptPath

$solutionPath = ConvertTo-AbsolutePath $SolutionName
if(!(Test-Path $solutionPath)){
		throw "Could not find the solution at $solutionPath"
}

$artifactsPath = ConvertTo-AbsolutePath $ArtifactsDirectory
if(Test-Path $artifactsPath){
	Write-Host "Cleaning $artifactsPath content" -ForegroundColor Yellow
	Remove-Item $artifactsPath -Recurse -Force
}

Invoke-Native -Title 'Check version' -Command { dotnet --version }
Invoke-Native -Title 'Restore Packages' -Command {
	dotnet restore $solutionPath `
		--artifacts-path $artifactsPath
}

Invoke-Native -Title "Build" -Command {
	dotnet build $solutionPath `
		--no-restore `
		--artifacts-path $artifactsPath `
		--configuration Release `
		"-p:VersionSuffix=$VersionSuffix"
}

Write-Host ''
Write-Host 'Build succeeded'  -ForegroundColor Green
