$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
foreach ($file in @('dist\SafeUSB-Eject.exe','dist\scripts\Safe-USB-Eject.ps1','LICENSE','installer.iss')) {
    if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Missing required file: $file" }
}
$cmd = Get-Command ISCC.exe -ErrorAction SilentlyContinue
$iscc = if ($cmd) { $cmd.Source } else { $null }
if (!$iscc) {
    $roots = @(${env:ProgramFiles(x86)}, $env:ProgramFiles, "$env:LOCALAPPDATA\Programs")
    foreach ($root in $roots) {
        if (!$root) { continue }
        $candidate = Join-Path $root 'Inno Setup 6\ISCC.exe'
        if (Test-Path -LiteralPath $candidate) { $iscc = $candidate; break }
    }
}
if (!$iscc) { throw 'Inno Setup 6 compiler not found. Install it with winget install --id JRSoftware.InnoSetup --exact.' }
& $iscc (Join-Path $PSScriptRoot 'installer.iss')
if ($LASTEXITCODE -ne 0) { throw "Installer compilation failed: $LASTEXITCODE" }
$out = Join-Path $PSScriptRoot 'installer-output\SafeUSB-Eject-Setup-0.2.7.exe'
if (!(Test-Path -LiteralPath $out)) { throw 'Expected installer not found.' }
Get-Item -LiteralPath $out | Select-Object FullName, Length
Get-FileHash -LiteralPath $out -Algorithm SHA256

# SIG # Begin signature block
# MIIFggYJKoZIhvcNAQcCoIIFczCCBW8CAQExCzAJBgUrDgMCGgUAMGkGCisGAQQB
# gjcCAQSgWzBZMDQGCisGAQQBgjcCAR4wJgIDAQAABBAfzDtgWUsITrck0sYpfvNR
# AgEAAgEAAgEAAgEAAgEAMCEwCQYFKw4DAhoFAAQUDsQE9TyVQdvA9Ntt7Fw/O8n9
# Lg2gggMWMIIDEjCCAfqgAwIBAgIQHMcFXO2KFp1HcmXs+nRW/DANBgkqhkiG9w0B
# AQsFADAhMR8wHQYDVQQDDBZIVi1Db2RlU2lnbi0yMDI2LUdFTjAxMB4XDTI2MDYx
# NzIxNTE1OVoXDTI4MDYxNzIyMDIwMFowITEfMB0GA1UEAwwWSFYtQ29kZVNpZ24t
# MjAyNi1HRU4wMTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBALV12gWV
# R1hHoSdHbVR5dyp99H5SL+b0VGPyxoZqPLz4GGGSzn3qdxgSEwduofW56UGcHFMF
# N3zI/YNh7tuyEIsLSQXKc1TiwqtD1b0D+XwGKY9Ns0Hc9eSSmCL2Yk7TTNVyMyyH
# P3fbK5aMokWFrSTbZnTmU0+ufcQkQaNygjrR2j3O+JOZyey6XlqV8WKxl5RN76WX
# v2baG0OP6ypswPFabSwrYblCfyfPgIQRtD1VFEG0B0WO3u+Agr9TMdrgDUW+JFPI
# eM06JfOHh2emr8lw/ijNFBojDxLDBnzcKUjbCn24QlC+qsLc3dRKv1JIDWP5DAuF
# PKa7E0h4zucm/LkCAwEAAaNGMEQwDgYDVR0PAQH/BAQDAgeAMBMGA1UdJQQMMAoG
# CCsGAQUFBwMDMB0GA1UdDgQWBBTv7z2lwMtf0vCCeuDDIyD3JiQKkzANBgkqhkiG
# 9w0BAQsFAAOCAQEAAtYpBx4018O+twFqLjZxMjRFPLI9rdN4+9msTd3e0bAmzPFU
# jRQO/8H/PsWNbKcPihugAc66YV8rWtQvDGO1XBy414jdgRzCOXLvrJWrt2N2nmBV
# opWK40pPzIhCC+EX1oX/mEEZVjoyzALXL5S55pygDCqY9n6ccG1qdDZ4Uy30Mz2A
# cAL1e8Try2gejKLJCUFoZErzmK289b2B8F7Howe9h8bekD1xWuUUR3+MGKYqP4Go
# HQ+dn8hpP2v2SslGouppBVs+T3MknKt1pP1f8VGpW53rzKZkxcNxQ/LzJO9gKzON
# mmlY+EWUXaYp9a0+7qCRvosdkf1bcx/y236y7zGCAdYwggHSAgEBMDUwITEfMB0G
# A1UEAwwWSFYtQ29kZVNpZ24tMjAyNi1HRU4wMQIQHMcFXO2KFp1HcmXs+nRW/DAJ
# BgUrDgMCGgUAoHgwGAYKKwYBBAGCNwIBDDEKMAigAoAAoQKAADAZBgkqhkiG9w0B
# CQMxDAYKKwYBBAGCNwIBBDAcBgorBgEEAYI3AgELMQ4wDAYKKwYBBAGCNwIBFTAj
# BgkqhkiG9w0BCQQxFgQUrFIbW0Poz3rkf7opGZ7Hv837DpQwDQYJKoZIhvcNAQEB
# BQAEggEAUJa8cqyokjkIxjuSSa/fe7AneTeIpDs5JYtERKHnkGYk64F1F5WMzqC7
# el/5/n5sXcuYOEyaV5Da9iyYE9APyuUG9lL6Iv+SD98GbwE1oSv+oX9Cqevi4kvZ
# 4mb6bA860BM7NcLrJBSYbCZiwtKGKTaAl4xJ0ITjQh8ffQ8XmyAdS8DeVzAUr1wA
# raqvh9lg4vXIVT43OTz/OKFSv/DkonyLxlFMSXSmWlux1FyzaqGeBOe5r/PMmIgZ
# 73xU8S4nwYR86vUaEBBqo1zh6le+/iQiRWuy6KO6xoraaViRZDajk96TrO4ieKHf
# hCyMYpqPDm5/5EZb1TMSV4DnuAsJ5g==
# SIG # End signature block
