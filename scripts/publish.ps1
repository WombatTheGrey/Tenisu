<#
	.SYNOPSIS
	Publishes the application to an output directoy
#>
[CmdletBinding()]
param(
	[Parameter(Mandatory)][String] $ProjectToPublishPath,
	[String] $ArtifactsDirectory = 'artifacts',
	[String] $PublishDirectoryName = 'published'
)

$commonScriptPath = Join-Path $PsScriptRoot "common.ps1"
Write-Host "Dot-sourcing $commonScriptPath"
. $commonScriptPath

$artifactsPath = ConvertTo-AbsolutePath $ArtifactsDirectory
if(! (Test-Path $artifactsPath)){
	throw "Could not find the artifacts at $artifactsPath"
}

$projectPath = ConvertTo-AbsolutePath $ProjectToPublishPath

$publishDirectory = Join-Path $artifactsPath $PublishDirectoryName
if(Test-Path $publishDirectory){
	Write-Host "Cleaning $publishDirectory" -ForegroundColor Yellow
	Remove-Item $publishDirectory -Recurse -Force
}

Invoke-Native -Title "Publishing" -Command {
	dotnet publish $projectPath `
		--no-build `
		--artifacts-path $artifactsPath `
		--configuration Release `
		--output $publishDirectory
}

Write-Host ''
Write-Host "Application published to $publishDirectory" -ForegroundColor Green
