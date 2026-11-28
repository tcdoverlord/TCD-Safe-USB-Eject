$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$tool = Get-Command rc.exe -ErrorAction SilentlyContinue
if ($tool) { $env:SAFEUSB_RC = $tool.Source } else {
    $sdk = Join-Path ${env:ProgramFiles(x86)} 'Windows Kits\10\bin'
    $rc = Get-ChildItem -LiteralPath $sdk -Directory -ErrorAction SilentlyContinue | Sort-Object Name -Descending | ForEach-Object { Join-Path $_.FullName 'x64\rc.exe' } | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
    if (!$rc) { throw 'Windows SDK rc.exe missing. Install Windows SDK with Visual Studio C++ Build Tools.' }
    $env:SAFEUSB_RC = $rc
}
& cargo build --release --locked --target x86_64-pc-windows-msvc
if ($LASTEXITCODE -ne 0) { throw 'Rust build failed.' }
New-Item -ItemType Directory -Force -Path 'dist\scripts','dist\logs' | Out-Null
Copy-Item 'target\x86_64-pc-windows-msvc\release\safe-usb-eject.exe' 'dist\SafeUSB-Eject.exe' -Force
Copy-Item 'scripts\Safe-USB-Eject.ps1' 'dist\scripts\Safe-USB-Eject.ps1' -Force
& "$PSScriptRoot\build-installer.ps1"

# SIG # Begin signature block
# MIIFggYJKoZIhvcNAQcCoIIFczCCBW8CAQExCzAJBgUrDgMCGgUAMGkGCisGAQQB
# gjcCAQSgWzBZMDQGCisGAQQBgjcCAR4wJgIDAQAABBAfzDtgWUsITrck0sYpfvNR
# AgEAAgEAAgEAAgEAAgEAMCEwCQYFKw4DAhoFAAQUvTeLSLLmU3GW9aq5GjFgF7h5
# VnmgggMWMIIDEjCCAfqgAwIBAgIQHMcFXO2KFp1HcmXs+nRW/DANBgkqhkiG9w0B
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
# BgkqhkiG9w0BCQQxFgQU/bwSd/JZ3WnM2epwtecs+xyjd/YwDQYJKoZIhvcNAQEB
# BQAEggEAmmad1hvmkQYzKyBIu6Q24FuNX4ozz78Ib1UbLheRdPqrpUg/e28KyFxU
# UaNk3sqrMEqapmpJBV9uQz0svKbOEDSqJ8j/7jmeWnh771Zyw9Qc5n9z9Jctp8K6
# LBO57KrW0gyBaK58wj/QljVcEHrD2PqwZw+FcVx+hZrBVrJRZdRXhMnfhLY/VhOk
# rzJLk6huAkwkBii1I85ymbIJB134ufoLRTwnq9d/OLlemPZK/69ePDrau5GkmyTf
# GaDdMyy8LsG6tXGjbGQFve+5LTftd4k+8kP8rIxSmq1b46dLIoKie2H3dKldqSer
# dhdTmZwPsckiHw0/jbyIaM6wGpYGxA==
# SIG # End signature block
