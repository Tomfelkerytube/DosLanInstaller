@echo off
:reloading
for /f "delims=" %%A in ('curl -s https://raw.githubusercontent.com/Tomfelkerytube/DosLanInstaller/refs/heads/main/LatestBuild-v1.6.3_BETA.txt') do set "latestbuild=%%A"
if "%1"=="--version" goto DosLanVersionFromCMD
set "DosLanDir=%USERPROFILE%\Desktop\DosLan.Installer.zip"
set "keyfile=%USERPROFILE%\doslan\doslan_private.key"
set "boot=%~dp0boot.bat"
set "service=%USERPROFILE%\doslan\service.bat"
:: C:\Program Files\DosLan\boot.bat
if not exist "%USERPROFILE%\doslan\" (
	mkdir "%USERPROFILE%\doslan"
	attrib +h "%USERPROFILE%\doslan"
)
if not exist "%service%" (
	echo @echo off > "%service%"
	echo set VERSIONNUM=1.7 >> "%service%"
	echo set BUILDNUM=STABLE >> "%service%"
	echo title DosLan 1.7 Stable >> "%service%"
	echo exit /b >> "%service%"
)
if not exist "%keyfile%" (
    powershell -NoProfile -Command "$b = New-Object byte[] 32; $r = [Security.Cryptography.RandomNumberGenerator]::Create(); try { $r.GetBytes($b); [IO.File]::WriteAllText($env:TEMP + '\doslan_key_temp', [Convert]::ToBase64String($b)) } finally { $r.Dispose() }"
    if exist "%TEMP%\doslan_key_temp" (
        move /y "%TEMP%\doslan_key_temp" "%keyfile%" >nul
		attrib +h "%keyfile%"
    )
)
if not exist "%USERPROFILE%\doslan\info" (
	echo :1.7;STABLE: > "%USERPROFILE%\doslan\info"
	attrib +h "%USERPROFILE%\doslan\info"
)
if not exist "%USERPROFILE%\doslan\addons\" (
	mkdir "%USERPROFILE%\doslan\addons"
	attrib +h "%USERPROFILE%\doslan\addons"
)
call "%service%"
if /i "%1"=="--dlpimdly" (
	if not exist "%USERPROFILE%\.dlicense" (
		goto terms
	)
	goto doslan_prompt
)
if /i "%1"=="--acceptlicense" (
	> "%USERPROFILE%\.dlicense" echo Accepted License
	>> "%USERPROFILE%\.dlicense" echo Time: %time% Date: %date%
	echo license accepted: Time - %time% : Date ^| %date% ^|
	cls
	goto message
)
:: For modding :)
for /f "delims=" %%x in (%keyfile%) do set pkey=%%x
if /i "%mfdmod%"=="%pkey%" (
	call "%USERPROFILE%\doslan\boot.bat"
) else (
	call "%boot%"
)
timeout /t 2 /nobreak > nul
cls
if exist "%USERPROFILE%\.dlicense" goto message
:terms
curl https://raw.githubusercontent.com/Tomfelkerytube/DosLanInstaller/refs/heads/main/LICENSE
choice /c YN /n /m "Please accept the Terms and Conditions. Y/N: "
if errorlevel 2 (
    echo License not accepted. Exiting...
    timeout /t 2 /nobreak > nul
    exit /b
)

> "%USERPROFILE%\.dlicense" echo Accepted License
>> "%USERPROFILE%\.dlicense" echo Time: %time% Date: %date%
cls
:message
if "%latestbuild%"=="Build %BUILDNUM%" (
    echo ========================================
    echo            Welcome to DosLan
    echo            Version %VERSIONNUM%
	echo            No Updates Avaiable
    echo ========================================
) else (
    echo ========================================
    echo            Welcome to DosLan
    echo            Version %VERSIONNUM%
	echo              Updates Available
    echo ========================================
)

:: Display help at start
echo Type 'help' to see available commands.
echo.

:doslan_prompt
if /i "%vbf%"=="d" (
	set /p "command=DosLan> "
	goto doslan_prompt_continue
)
if /i "%vbf%"=="e" (
	set /p "command=root@<%USERNAME%> "
	goto doslan_prompt_continue
) else (
	goto error
)

:doslan_prompt_continue
for /f "tokens=1,*" %%A in ("%command%") do (
    set "cmd=%%A"
    set "args=%%B"
)
:: --- Command Handling ---
if /i "%cmd%"=="cleancache" goto cache
if /i "%cmd%"=="settings" goto settings
if /i "%cmd%"=="addon" goto addon
if /i "%cmd%"=="utilman" goto utilman
if /i "%cmd%"=="reload" goto reload
if /i "%cmd%"=="td" goto timedate
if /i "%cmd%"=="dt" goto datetime
if /i "%cmd%"=="info" goto info
if /i "%cmd%"=="Update" goto upgrade
if /i "%cmd%"=="version" goto version
if /i "%cmd%"=="help" goto help
if /i "%cmd%"=="date" goto datecmd
if /i "%cmd%"=="time" goto timecmd
if /i "%cmd%"=="dir" goto dircmd
if /i "%cmd%"=="clear" cls & goto doslan_prompt
if /i "%cmd%"=="rickroll" goto rickroll
if /i "%cmd%"=="calc" goto calc
if /i "%cmd%"=="ping" goto pingcmd
if /i "%cmd%"=="game" goto gamecmd
if /i "%cmd%"=="exit" goto end

echo Unknown command: %command%
goto doslan_prompt

:: --- Commands ---
:settings
if not exist "%USERPROFILE%\doslan\addons\app.setting.id" (
	echo Unknown command: %command%
	goto doslan_prompt
)
echo Settings is currently not finished, so this is for now an info center.
if /i "%args%"=="key" (
	echo Your current Private doslan key:
	type "%keyfile%"
	echo.
	goto doslan_prompt
)
echo DosLan Build: %BUILDNUM%
echo DosLan Version: %VERSIONNUM%
goto doslan_prompt

:addon
if /i "%args%"=="" (
	echo Addon GT-OP (Generic Text-only Program^)
) else (
	echo Addon GT-OP
)
if /i "%args%"=="help" (
	echo Commands:
	echo ^|- addon -i ^<addon^> -- Install an addon
	echo ^|- addon -a ^<nothing^> -- Pop-up an list of addons currently avaiable.
	echo ^|- addon -d ^<addon^> -- Uninstall an addon.
	goto doslan_prompt
)
if /i "%args%"=="-i" (
	echo None apps selected!
	goto doslan_prompt
)
if /i "%args%"=="-i settings" (
	if not exist "%USERPROFILE%\doslan\addons\app.setting.id" (
		echo installed > "%USERPROFILE%\doslan\addons\app.setting.id"
		attrib +h "%USERPROFILE%\doslan\addons\app.setting.id"
		echo App installed!
		echo To open it, run: 'settings'
		goto doslan_prompt
	) else (
		echo App already installed!
		goto doslan_prompt
	)
)
if /i "%args%"=="-d" (
	echo None apps selected!
	goto doslan_prompt
)
if /i "%args%"=="-d settings" (
	if exist "%USERPROFILE%\doslan\addons\app.setting.id" (
		attrib -h "%USERPROFILE%\doslan\addons\app.setting.id"
		del "%USERPROFILE%\doslan\addons\app.setting.id"
		echo App uninstalled!
		goto doslan_prompt
	) else (
		echo App not installed!
		goto doslan_prompt
	)
)

if /i "%args%"=="" (
	echo Commands:
	echo ^|- addon -i ^<addon^> -- Install an addon
	echo ^|- addon -a ^<nothing^> -- Pop-up an list of addons currently avaiable.
	echo ^|- addon -d ^<addon^> -- Uninstall an addon.
	goto doslan_prompt
)

if /i "%args%"=="-a" (
	echo Apps currently that can be installed:
	echo 'settings'
	goto doslan_prompt
) else (
	echo Command not recognized!
	goto doslan_prompt
)

:reload
cls
goto reloading

:timedate
echo.
echo Current Time: %TIME%		Current Date: %DATE%
echo.
goto doslan_prompt

:datetime
echo.
echo Current Date: %DATE%		Current Time: %TIME%
echo.
goto doslan_prompt

:cache
echo Are you sure you want to clear the cache? this will remove the service.bat data.
echo 1. Yes
echo 2. No
choice /c 12 /n /m "Choose an option: "
if errorlevel 2 goto doslan_prompt
if errorlevel 1 goto cache_clear

:cache_clear
echo Clearing cache...
del "%service%"
attrib -h "%keyfile%"
del "%keyfile%"
echo Cleared.
echo Press enter to quit DosLan.
pause>nul
exit /b

:info
for /f "delims=" %%A in ('curl -s https://raw.githubusercontent.com/Tomfelkerytube/DosLanInstaller/refs/heads/main/LatestBuild-v1.6.3_BETA.txt') do set "latestbuild=%%A"
echo.
echo =====================
echo      DosLan Info
echo =====================
echo Version %VERSIONNUM%
if "%latestbuild%"=="Build %BUILDNUM%" (
    echo Build %BUILDNUM% [Latest]
) else (
    echo Build %BUILDNUM% [Updates Avaiable]
)
echo.
echo Latest Build:
echo %latestbuild%
echo.
echo If the Latest Build says something like "Build 1002" or "Build 1029",
echo run the command: Update
echo.
echo The updater may download:
echo  - DS162_WIZARD.EXE
echo  - DS162_BUILD10xx.EXE
echo.
echo If you get a .zip file:
echo  - Extract it
echo  - Look for: Data folder, Installer.bat, etc.
echo  - That means it is the ZIP Edition
echo.
goto doslan_prompt

:version
echo.
echo DosLan Mini Terminal Version %VERSIONNUM%
echo What's New:
echo Added a command Called utilman it has a bunch of cool things!
echo.
goto doslan_prompt

:help
for /f "delims=" %%A in ('curl -s https://raw.githubusercontent.com/Tomfelkerytube/DosLanInstaller/refs/heads/main/LatestBuild-v1.6.3_BETA.txt') do set "latestbuild=%%A"
echo.
echo Available commands:
echo addon     - DosLan Addon Utility
echo utilman   - DosLan Utility Man
echo reload    - Reload DosLan
echo clear     - Clears the screen
echo info      - Show DosLan Information, Version, Build, etc.
echo version   - Show DosLan version and what's new
echo date      - Display current date
echo ^|- dt     - Display current Date First and Time Second
echo time      - Display current time
echo ^|- td     - Display current Time First and Date Second
echo dir       - List files in current directory
echo calc      - Launch Windows Calculator
echo rickroll  - Classic ASCII Rickroll (curl required)
echo ping      - Simulate a network ping
echo game      - Mini typing game
echo help      - Show this help menu
echo exit      - Exit DosLan (CTRL+C also works)
if not "%latestbuild%"=="Build %BUILDNUM%" (
	echo Update - Installs DosLan1.6 or DosLan1.7 into "%USERPROFILE%\Downloads" *curl Required* [Updates Available]
)
echo.
goto doslan_prompt

:datecmd
echo.
echo Current Date: %DATE%
echo.
goto doslan_prompt

:timecmd
echo.
echo Current Time: %TIME%
echo.
goto doslan_prompt

:dircmd
echo.
echo Directory Listing:
dir
echo.
goto doslan_prompt

:calc
echo.
echo Launching Calculator...
start calc.exe
echo.
goto doslan_prompt

:rickroll
echo.
echo Get ready for the classic ASCII Rickroll! 🎵
echo (Press CTRL+C to exit immediately)
echo.
curl ascii.live/rick
echo.
goto doslan_prompt

:pingcmd
echo.
echo Pinging 127.0.0.1 with 4 bytes of data:
ping 127.0.0.1 -n 4
echo.
goto doslan_prompt

:gamecmd
echo.
echo Mini Typing Game!
echo Type this sentence as fast as you can:
set "sentence=The quick brown fox jumps over the lazy dog"
echo %sentence%
set /p userinput=Your attempt: 
if "%userinput%"=="%sentence%" (
    echo Perfect! You typed it correctly.
) else (
    echo Oops! There were mistakes.
)
echo.
goto doslan_prompt

:utilman
cls
cd /d "%USERPROFILE%"
subst T: "C:\Program Files\DosLan"
echo Crosoft DosLan [Version 1.7]
echo (c) Crosoft Corporation. All rights reserved.
echo.
:utilman_input
set "utilinput=id2023930k3k2kk3uuodoosidoooooimpossibleidtogetiadimasmdimsidmaidsmiasmdiamsdiasmdiasmdiadm"
set /p utilinput=%cd%^>

for /f "tokens=1*" %%A in ("%utilinput%") do (
    set "cmd=%%A"
    set "args=%%B"
)

if /i "%cmd%"=="id2023930k3k2kk3uuodoosidoooooimpossibleidtogetiadimasmdimsidmaidsmiasmdiamsdiasmdiasmdiadm" goto utilman_input
if /i "%cmd%"=="help" goto utilman_help
if /i "%cmd%"=="cd" goto utilman_cd
if /i "%cmd%"=="cd.." goto utilman_cd-dot-dot
if /i "%cmd%"=="ls" goto utilman_ls
if /i "%cmd%"=="dir" goto utilman_dir
if /i "%cmd%"=="quit" goto utilman_quit
if /i "%cmd%"=="mkdir" goto utilman_mkdir
if /i "%cmd%"=="touch" goto utilman_touch
if /i "%cmd%"=="rmdir" goto utilman_rmdir
if /i "%cmd%"=="rm" goto utilman_rm
if /i "%cmd%"=="reload" goto utilman_reload
if /i "%cmd%"=="doslandrive" goto utilman_switchdrive

echo '%utilinput%' is not recognized as an internal or external command,
echo operable program or batch file.
echo.
goto utilman_input

:utilman_cd-dot-dot
cd ..
echo.
goto utilman

:utilman_cd
if /i "%args%"=="" (
	cd
	echo.
) else (
	cd %args%
	echo.
)
goto utilman_input

:utilman_ls
if /i "%args%"=="" (
	dir /d
	echo.
) else (
	dir /d %args%
	echo.
)
goto utilman_input

:utilman_dir
if /i "%args%"=="" (
	dir
	echo.
) else (
	dir %args%
	echo.
)
goto utilman_input

:utilman_mkdir
if /i "%args%"=="" (
	mkdir
	echo.
) else (
	mkdir %args%
	echo.
)
goto utilman_input

:utilman_touch
if /i "%args%"=="" (
	echo touch [filename][.fileextension]
) else (
	if exist "%args%" (
		echo This file already exists!
		goto utilman_input
	)
	echo > %args%
)
goto utilman_input

:utilman_rmdir
if /i "%args%"=="" (
	echo rmdir [Folder]
) else (
	rmdir %args%
)
goto utilman_input

:utilman_rm
if /i "%args%"=="" (
	echo rmdir [filename][.fileextension]
) else (
	del %args%
)
goto utilman_input

:utilman_switchdrive
T:
cd T:
goto utilman_input

:utilman_help
echo ---------------------------- Commands ----------------------------
echo help         - Show this menu
echo cd           - Change Directory
echo ls           - List Directories/Files in the current Directory
echo dir          - List Directories/Files in the current Directory
echo quit         - Exit UtilMan
echo mkdir        - Make a Directory
echo touch        - Make a File
echo rmdir        - Remove/Delete the Directory
echo rm           - Remove/Delete a File
echo doslandrive  - Switch to the DosLan Drive
echo reload       - Reload UtilMan
echo ------------------------------------------------------------------
echo.
goto utilman_input

:utilman_reload
cls
goto utilman

:utilman_quit
echo Quiting...
subst /D T:
goto doslan_prompt

:end
echo Exiting DosLan...
pause
exit /b

:upgrade
REM === Download the ZIP to the Downloads folder ===
curl -L -o "%USERPROFILE%\Downloads\DosLan1.6.zip" ^
"https://github.com/Tomfelkerytube/DosLanInstaller/releases/download/v1.6.2-pre/DosLan.Installer.zip"

REM === Check if download was successful ===
if not exist "%USERPROFILE%\Downloads\DosLan1.6.zip" (
    echo Failed to download DosLan1.6.zip
    pause
    goto message
)

REM === Extract the ZIP to a clearly named folder on Desktop ===
set "ExtractDir=%USERPROFILE%\Desktop\DosLanExtracted"

REM Create the folder in case it doesn’t exist
if not exist "%ExtractDir%" mkdir "%ExtractDir%"

powershell -NoLogo -NoProfile -Command ^
"Expand-Archive -Path '%USERPROFILE%\Downloads\DosLan1.6.zip' -DestinationPath '%ExtractDir%' -Force"

REM === Check if extraction worked ===
if not exist "%ExtractDir%" (
    echo Extraction failed: %ExtractDir% not found.
    pause
    goto message
)

REM === Change directory to the extracted folder ===
cd /d "%ExtractDir%"

REM === Get current day of the week into a variable 'day' ===
for /f %%i in ('powershell -command "(Get-Date).DayOfWeek"') do set "day=%%i"

REM === Show a message box using VBScript ===
set "vbspath=%TEMP%\DosLanUpgrade%day%.vbs"
echo MsgBox "Updated DosLan! Look on your Desktop and you will see the DosLan Installer!", vbInformation, "DosLan Upgrader" > "%vbspath%"
wscript "%vbspath%"

REM === Return to the DosLan prompt directory ===
cd %USERPROFILE%\Desktop
ren "DosLanExtracted" "DosLan Installer"
cd /d "C:\Program Files\DosLan\MountCMDFile"
cls
goto message

:error
echo Error while using DosLan.
echo Go to https://dellcrosoft.weebly.com/contact.html and into the Help section.
pause>nul
exit /b

:DosLanVersionFromCMD
echo Copyright (C) CrosoftTM 2021 - 2026 / 12 / 2 (Almost 2027^)
echo DosLan Version 1.7 Official
