param([ValidateSet("wii","wiiu","ps2","ps3","ps4","xbox","xboxone","dreamcast")][string]$Console = "ps4", [string]$Drive = "E:")
if(-not (Test-Path "$Drive\")){throw "Target drive $Drive not found!"}
$map = @{
    wii = @("apps","wbfs","games","saves","covers")
    wiiu = @("wiiu\environments\aroma","wiiu\apps","install","saves")
    ps2 = @("DVD","CD","ART","CFG","CHT","THM","VMC","APPS")
    ps3 = @("PS3ISO","PS2ISO","PSXISO","PSPISO","packages")
    ps4 = @("PS4\PACKAGES","PS4\SAVEDATA","PS4\THEMES","GoldHEN\cheats","GoldHEN\plugins")
    xbox = @("Games","Emulators","Media","Themes")
    xboxone = @("Games\PS2","Games\GC","Games\Wii","Games\PS1","Games\PSP","Games\SNES","BIOS","Saves")
    dreamcast = @("01","02","03","Themes")
}
$map[$Console] | ForEach-Object { New-Item "$Drive\$_" -ItemType Directory -Force | Out-Null }
py "$PSScriptRoot\build_console_art.py" "$Drive\"
Write-Host "Configured $Drive for $($Console.ToUpper())!" -ForegroundColor Green
