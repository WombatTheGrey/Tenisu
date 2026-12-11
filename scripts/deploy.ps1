<#
	.SYNOPSIS
	Zips and deploys the packages to Azure App Service
#>
[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSReviewUnusedParameter', 'ResourceGroup', Justification = 'False positif')]
[CmdletBinding()]
param(
	[Parameter(Mandatory)][String] $PackagePath,
	[Parameter(Mandatory)][String] $ResourceGroup,
	[Parameter(Mandatory)][String] $AppName
)

#Zips the content of the target Directory, not the directory itself.
#result will be "target.zip/*" instead of "target.zip/target/*"
function Compress-Directory{
	param(
		[Parameter(Mandatory)][String] $targetPath
	)

	$absolutePath = ConvertTo-AbsolutePath $targetPath
	if(!(Test-Path $absolutePath)){
		throw "Could not find the directory to zip at $absolutePath"
	}

	$publishDirectoryName = Split-Path $absolutePath -Leaf
	$publishDirectoryParent = Split-Path $absolutePath -Parent
	$zipPath = Join-Path $publishDirectoryParent "$publishDirectoryName.zip"

	if(Test-Path $zipPath){
		Write-Host "Deleting zip at $zipPath" -ForegroundColor Yellow
		Remove-Item $zipPath -Force
	}

	Compress-Archive -Path (Join-Path $absolutePath '*') -DestinationPath $zipPath

	return $zipPath
}

#Main Body :
$commonScriptPath = Join-Path $PsScriptRoot "common.ps1"
Write-Host "Dot-sourcing $commonScriptPath"
. $commonScriptPath

$zipFile = Compress-Directory($PackagePath)
$zipSize = [math]::Round((Get-Item $zipFile).Length / 1MB, 4)
Write-Host "File zipped at $zipFile ($zipSize MB)"


#Check if we are correctly logged in to Azure CLI
Invoke-Native -Title 'Check Azure CLI login' -Command {
	az account show --output none
}

Invoke-Native -Title "Deploy zip to $AppName" -Command {
	az webapp deploy `
		--resource-group $ResourceGroup `
		--name $AppName `
		--src-path $zipFile `
		'--type' zip `
		--verbose
}

Write-Host ''
Write-Host "Deployment sent to $AppName" -ForegroundColor Green
