@echo off
:reloading
for /f "delims=" %%A in ('curl -s https://raw.githubusercontent.com/Tomfelkerytube/DosLanInstaller/refs/heads/main/LatestBuild-v1.6.3_BETA.txt') do set "latestbuild=%%A"
if "%1"=="--version" goto DosLanVersionFromCMD
set "DosLanDir=%USERPROFILE%\Desktop\DosLan.Installer.zip"
set "VERSIONNUM=1.6.3"
set "BUILDNUM=BETA"
title DosLan %VERSIONNUM%
if /i "%1"=="--dlpimdly" (
	if not exist "C:\Program Files\DosLan\MountCMDFile\copyright_accepted" (
		goto license_please_accept_terms_and_condicions
	)
	goto doslan_prompt
)
if "%1"=="--acceptlicense" goto doslan_prompt
:: ========================================
:: DosLan Mini Terminal
:: ========================================
echo ############################################################################################
echo ####    ####    #####            #####     ##############     ##############              ##
echo ####    ####    #####            #####     ##############     ##############              ##
echo ####    ####    #####    #############     ##############     ##############              ##
echo ####    ####    #####    #############     ##############     ##############    ######    ##
echo ####            #####            #####     ##############     ##############    ######    ##
echo ####    ####    #####    #############     ##############     ##############    ######    ##
echo ####    ####    #####    #############     ##############     ##############              ##
echo ####    ####    #####            #####              #####              #####              ##
echo ####    ####    #####            #####              #####              #####              ##
echo ############################################################################################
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
	echo              Updates Avaiable
    echo ========================================
)

:: Display help at start
echo Type 'help' to see available commands.
echo.

:doslan_prompt
set /p "command=DosLan> "

:: Convert input to lowercase for easier comparison
set "cmd=%command%"

:: --- Command Handling ---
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
	echo Update - Installs DosLan1.6 or DosLan1.7 into "%USERPROFILE%\Downloads" *curl Required* [Updates Avaiable]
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
echo Crosoft DosLan [Version 1.6.3]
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

:DosLanVersionFromCMD
echo Copyright (C) CrosoftTM 2021 - 2026
echo DosLan Version 1.6.3 Official
