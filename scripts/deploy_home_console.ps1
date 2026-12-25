param([ValidateSet("wii","wiiu","ps2","ps3","xbox","dreamcast")][string]$Console = "wii", [string]$Drive = "E:")
if(-not (Test-Path "$Drive\")){throw "Target drive $Drive not found!"}
$map = @{
    wii = @("apps","wbfs","games","saves","covers")
    wiiu = @("wiiu\environments\aroma","wiiu\apps","install","saves")
    ps2 = @("DVD","CD","ART","CFG","CHT","THM","VMC","APPS")
    ps3 = @("PS3ISO","PS2ISO","PSXISO","PSPISO","packages")
    xbox = @("Games","Emulators","Media","Themes")
    dreamcast = @("01","02","03","Themes")
}
$map[$Console] | ForEach-Object { New-Item "$Drive\$_" -ItemType Directory -Force | Out-Null }
py "$PSScriptRoot\build_console_art.py" "$Drive\"
Write-Host "Configured $Drive for $($Console.ToUpper())!" -ForegroundColor Green
