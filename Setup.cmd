@echo off
setlocal
cd /d "%~dp0" || exit /b 1
if not exist runtime mkdir runtime
echo Installing shiboken6 6.12.1 from PyPI...
if not exist "shiboken6.zip" curl.exe --fail --location --retry 3 --connect-timeout 15 --max-time 600 "https://files.pythonhosted.org/packages/d7/6e/afda9ab9c5a148af65ac154815b1a857407e35c3b9a629bf08bceb308ff2/shiboken6-6.12.1-cp310-abi3-win_amd64.whl" -o "shiboken6.zip.part" || goto fail
if not exist "shiboken6.zip" move /y "shiboken6.zip.part" "shiboken6.zip" >nul
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $stream=[IO.File]::OpenRead('shiboken6.zip'); $hash=[BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($stream)).Replace('-',''); $stream.Dispose(); if ($hash -ne '2f1946526681a6b18c5cb9bc3dd40c30d1eb1e074d5ae092ab05ecdd9b50b8ff') {exit 1}" || goto fail
tar.exe -xf "shiboken6.zip" -C runtime || goto fail
echo Installing PySide6-Essentials 6.12.1 from PyPI...
if not exist "PySide6-Essentials.zip" curl.exe --fail --location --retry 3 --connect-timeout 15 --max-time 600 "https://files.pythonhosted.org/packages/6f/f0/8db372b4730d9a847edd7c1007f23a468e5ee529a322a2e7d26fc788186f/pyside6_essentials-6.12.1-cp310-abi3-win_amd64.whl" -o "PySide6-Essentials.zip.part" || goto fail
if not exist "PySide6-Essentials.zip" move /y "PySide6-Essentials.zip.part" "PySide6-Essentials.zip" >nul
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $stream=[IO.File]::OpenRead('PySide6-Essentials.zip'); $hash=[BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($stream)).Replace('-',''); $stream.Dispose(); if ($hash -ne 'b5b31abbf2d5c64e8b756d81b198744ef62b0a3c47f0e33ca87523fdd369a9ea') {exit 1}" || goto fail
tar.exe -xf "PySide6-Essentials.zip" -C runtime || goto fail
echo Ready. Double-click FormGather.exe to start.
if not defined FG_TEST pause
exit /b 0
:fail
echo Setup failed. Check your connection and free space. Re-extract the app to a fresh folder before retrying.
if not defined FG_TEST pause
exit /b 1
