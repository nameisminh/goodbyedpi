@ECHO OFF
REM Go dich vu GoodbyeDPI da cai bang service_install_steam.cmd

net session >nul 2>&1
IF ERRORLEVEL 1 (
  echo [LOI] Hay chuot phai vao file nay va chon "Run as administrator".
  pause
  exit /b 1
)

sc stop "GoodbyeDPI"
sc delete "GoodbyeDPI"
sc stop "WinDivert"
sc delete "WinDivert"
sc stop "WinDivert14"
sc delete "WinDivert14"
echo.
echo Da go GoodbyeDPI. Co the xoa thu muc C:\goodbyedpi neu muon.
pause
