param([ValidateSet("gamecube","wii","wiiu","ps2","ps3","ps4","ps5","xbox","xbox360","xboxone","dreamcast","classic")][string]$Console = "gamecube", [string]$Drive = "E:")
if(-not (Test-Path "$Drive\")){throw "Target drive $Drive not found!"}
$map = @{
    gamecube = @("swiss","Games","cheats","Themes")
    wii = @("apps","wbfs","games","saves","covers")
    wiiu = @("wiiu\environments\aroma","wiiu\apps","install","saves")
    ps2 = @("DVD","CD","ART","CFG","CHT","THM","VMC","APPS")
    ps3 = @("PS3ISO","PS2ISO","PSXISO","PSPISO","packages")
    ps4 = @("PS4\PACKAGES","PS4\SAVEDATA","PS4\THEMES","GoldHEN\cheats","GoldHEN\plugins")
    ps5 = @("PS5\etaHEN","PS5\Games","PS5\PS4_PKG","PS5\Cheats")
    xbox = @("Games","Emulators","Homebrew","Media","Themes")
    xbox360 = @("Games","Homebrew","Emulators","Plugins","Themes")
    xboxone = @("Games\PS2","Games\GC","Games\Wii","Games\PS1","Games\PSP","Games\SNES","BIOS","Saves")
    dreamcast = @("01","02","03","Themes")
    classic = @("N64","SNES","NES","Genesis","SegaCD","PCEngine","NeoGeo","Saves")
}
$map[$Console] | ForEach-Object { New-Item "$Drive\$_" -ItemType Directory -Force | Out-Null }
py "$PSScriptRoot\build_console_art.py" "$Drive\"
Write-Host "Configured $Drive for $($Console.ToUpper())!" -ForegroundColor Green
