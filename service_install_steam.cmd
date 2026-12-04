@ECHO OFF
REM Cai GoodbyeDPI thanh dich vu tu chay khi bat may (de mo Steam Store / Community)

net session >nul 2>&1
IF ERRORLEVEL 1 (
  echo [LOI] Hay chuot phai vao file nay va chon "Run as administrator".
  pause
  exit /b 1
)

set _arch=x86
IF "%PROCESSOR_ARCHITECTURE%"=="AMD64" (set _arch=x86_64)
IF DEFINED PROCESSOR_ARCHITEW6432 (set _arch=x86_64)

set _dest=C:\goodbyedpi

echo Tat GoodbyeDPI dang chay (neu co)...
sc stop "GoodbyeDPI" >nul 2>&1
taskkill /IM goodbyedpi.exe /F >nul 2>&1
sc delete "GoodbyeDPI" >nul 2>&1
timeout /t 2 /nobreak >nul

IF /I "%~dp0"=="%_dest%\" GOTO skipcopy
echo Sao chep GoodbyeDPI vao %_dest% ...
robocopy "%~dp0." "%_dest%" /E /NFL /NDL /NJH /NJS /NP >nul
IF ERRORLEVEL 8 (
  echo [LOI] Khong sao chep duoc vao %_dest%.
  pause
  exit /b 1
)
:skipcopy

REM -8 = giong -9 nhung khong chan QUIC; --blacklist = chi tac dong len ten mien Steam
echo Tao dich vu GoodbyeDPI (chi ap dung cho Steam)...
sc create "GoodbyeDPI" binPath= "\"%_dest%\%_arch%\goodbyedpi.exe\" -8 --blacklist \"%_dest%\steam-blacklist.txt\"" start= auto
sc description "GoodbyeDPI" "Vuot chan DPI de mo Steam Store / Community"
sc start "GoodbyeDPI"

echo.
sc query "GoodbyeDPI" | find "RUNNING" >nul && (echo [OK] GoodbyeDPI dang chay va se tu khoi dong cung Windows.) || (echo [LOI] Dich vu chua chay duoc, xem thong bao o tren.)
pause
