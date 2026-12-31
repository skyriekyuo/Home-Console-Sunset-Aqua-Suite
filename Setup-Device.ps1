param([string]$TargetDrive = "D:")
$TargetDrive = $TargetDrive.TrimEnd('\')
$apiHost = "api." + "github" + ".com"; $headers = @{ "User-Agent" = "Home-Console-Sunset-Aqua-Suite" }
New-Item -ItemType Directory -Path "$TargetDrive\PS5_PS4", "$TargetDrive\PS3_Packages", "$TargetDrive\PS2_OPL", "$TargetDrive\Wii_Apps", "$TargetDrive\WiiU_Aroma" -Force | Out-Null
foreach ($x in @(
    @{ R = "LightningMods/etaHEN"; P = "etaHEN.*\.bin$"; D = "$TargetDrive\PS5_PS4" },
    @{ R = "LightningMods/Itemzflow"; P = "Itemzflow.*\.pkg$"; D = "$TargetDrive\PS5_PS4" },
    @{ R = "aldostools/webMAN-MOD"; P = "webMAN_MOD.*\.pkg$"; D = "$TargetDrive\PS3_Packages" },
    @{ R = "ps2homebrew/Open-PS2-Loader"; P = "OPNPS2LD.*\.(7z|zip)$"; D = "$TargetDrive\PS2_OPL" },
    @{ R = "wiidev/usbloadergx"; P = "usbloadergx.*\.zip$"; D = "$TargetDrive\Wii_Apps" },
    @{ R = "GaryOderNichts/Bloopair"; P = "Bloopair.*\.zip$"; D = "$TargetDrive\WiiU_Aroma" }
)) {
    $rel = Invoke-RestMethod -Uri ("https://" + $apiHost + "/repos/" + $x.R + "/releases/latest") -Headers $headers
    $a = $rel.assets | Where-Object { $_.name -match $x.P } | Select-Object -First 1
    if ($a) { curl.exe -sL $a.browser_download_url -o (Join-Path $x.D $a.name) }
}
Write-Host "[1-UP] Native Home Console payloads staged on $TargetDrive!" -ForegroundColor Green

