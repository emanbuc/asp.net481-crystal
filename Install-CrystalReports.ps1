[CmdletBinding()]
param ()

# Crystal Reports runtime 32bit installer
$installerPath = 'installCrystal\CR13SP32MSI32_0-80007712.MSI'

Write-Verbose 'Installing library...'
Start-Process msiexec.exe -Wait -NoNewWindow -ArgumentList "/i $installerPath /quiet /qn /norestart /l*v install.log"

# delete archive
Write-Verbose 'Removing archive...'
Remove-Item -Path $installerPath
