<#
	.SYNOPSIS
	Contains general settings and a helper method
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-RepoRoot{
	# Split-Path Parent is the same as Cd ..
	# Two levels: .pipelines/scripts/ -> .pipelines/ -> repo root
	return Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
}

function ConvertTo-AbsolutePath{
	param(
		[Parameter(Mandatory)][String] $Path
		)
	$root = Get-RepoRoot
	return [System.IO.Path]::GetFullPath($Path, $root)
}

function Invoke-Native{
	param(
		[Parameter(Mandatory)][String] $Title,
		[Parameter(Mandatory)][Scriptblock] $Command
	)

	Write-Host ''
	Write-Host "==> $Title" -ForegroundColor Blue

	# "| Out-Host" sends the program's output straight to the console, to avoid polluting this function's return value.
	& $Command | Out-Host

	if ($LASTEXITCODE -ne 0){
		throw "Command Failed : '$Title' with ExitCode = '$LASTEXITCODE'"
	}
}
