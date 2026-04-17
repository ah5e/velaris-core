$zipUrl = "https://raw.githubusercontent.com/ah5e/velaris-core/main/velaris-core.zip"
$zipPath = "$env:TEMP\velaris.zip"
$extractPath = "$env:TEMP\VELARIS"

Invoke-WebRequest $zipUrl -OutFile $zipPath

Expand-Archive $zipPath -DestinationPath $extractPath -Force

$exe = Get-ChildItem $extractPath -Recurse -Filter *.exe | Select-Object -First 1

Start-Process $exe.FullName -Verb runAs
