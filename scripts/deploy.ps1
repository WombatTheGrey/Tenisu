<#
	.SYNOPSIS 
	Zips and deploys the packages to Azure App Service
#>
[CmdletBinding()]
param(
	[Parameter(Mandatory)][String] $PublishPath,
	[Parameter(Mandatory)][String] $ResourceGroup,
	[Parameter(Mandatory)][String] $AppName
)

#Zips the content of the target Directory, not the directory itself. 
#result will be "target.zip/*" instead of "target.zip/target/*"
function Zip-Directory{
	param(
		[Parameter(Mandatory)][String] $targetPath
	)
	
	$absolutePath = ConvertTo-AbsolutePath $targetPath
	if(!(Test-Path $absolutePath)){
		throw "Could not find the directory to zip at $publishAbsolutePath"
	}
	
	$publishDirectoryName = Split-Path $publishAbsolutePath -Leaf
	$publishDirectoryParent = Split-Path $publishAbsolutePath -Parent
	$zipPath = Join-Path $publishDirectoryParent "$publishDirectoryName.zip"
	
	if(Test-Path $zipPath){
		Remove-Item $zipPath -Force
	}
	
	Compress-Archive -Path (Join-Path $targetPath '*') -DestinationPath $zipPath 
	
	return $targetPath
}

#Main Body :
$commonScriptPath = Join-Path $PsScriptRoot "common.ps1"
Write-Host "Dot-sourcing $commonScriptPath"
. $commonScriptPath

$zipFile = Zip-Directory(publishPath)
$zipSize = [math]::Round((Get-Item $zipPath).Length / 1MB, 4)
Write-Host "File zipped at $zipFile ($zipSize MB)"


#Check if we are correctly logged in to Azure CLI
Invoke-Native -Title 'Check Azure CLI login' -Command {
	az account show --output none
}

Invoke-Native -Title "Deploy zip to $AppName" -Command {
	az webapp Deploy `
		--resource-group $ResourceGroup
		--name $AppName
		--src-path $zipFile
		--type zip
}

Write-Host ''
Write-Host "Deployment sent to $AppName. Next: smoke-test.ps1." -ForegroundColor Green