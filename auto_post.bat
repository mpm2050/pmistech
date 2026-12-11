@echo off
setlocal EnableDelayedExpansion
#Checkin
:: Convert current date to YYYYMMDD using %DATE%
for /f "tokens=1-3 delims=/.- " %%a in ("%DATE%") do (
    set d1=%%a
    set d2=%%b
    set d3=%%c
)

:: Detect format and normalize
if "!d1:~4,1!"=="-" (
    :: YYYY-MM-DD
    set year=!d1!
    set month=!d2!
    set day=!d3!
) else (
    :: DD-MM-YYYY or MM-DD-YYYY
    set year=!d3!
    set month=!d2!
    set day=!d1!
)

:: Extract time parts (hh:mm:ss)
for /f "tokens=1-3 delims=:." %%h in ("%TIME%") do (
    set hour=%%h
    set minute=%%i
    set second=%%j
)

:: Handle leading space in hour (when <10)
if "!hour:~0,1!"==" " set hour=0!hour:~1,1!

:: Final output
echo !year!-!month!-!day! !hour!:!minute!:!second!

set filename=!year!!month!!day!.md

echo Filename: %filename%

:: @echo off
:: setlocal enabledelayedexpansion
:: 
:: :: Get the current date in YYYYMMDD format
:: for /f "tokens=2 delims==" %%i in ('"wmic os get localdatetime /value"') do set datetime=%%i
:: set year=!datetime:~0,4!
:: set month=!datetime:~4,2!
:: set day=!datetime:~6,2!
:: ::set filename=!year!!month!!day!.md

:: Specify the folder where you want to create the file
set folder=content\posts


: Prompt the user for a folder number
echo Select a folder number:
echo 1. taaa
echo 2. state_songs
echo 3. sanadhanadharmam
echo 4. think-big - Uyarvullal
echo 5. work-culture - வேலைக்கலாச்சாரம்
echo 6. asp_dot_net_core
set /p PostFolderNamenum=Enter folder number: 

:: Set the folder path based on user input
if "%PostFolderNamenum%"=="1" set PostFolderName=taaa
if "%PostFolderNamenum%"=="2" set PostFolderName=state_songs
if "%PostFolderNamenum%"=="3" set PostFolderName=sanadhanadharmam
if "%PostFolderNamenum%"=="4" set PostFolderName=think-big
if "%PostFolderNamenum%"=="5" set PostFolderName=work-culture
if "%PostFolderNamenum%"=="6" set PostFolderName=asp_dot_net_core


set "foundFolder="
for /f "delims=" %%D in ('dir /ad /s /b "!folder!" 2^>nul') do (
    if /i "%%~nxD"=="!PostFolderName!" if not defined foundFolder set "foundFolder=%%~fD"
)
if defined foundFolder (
    set "folder=!foundFolder!"
) else (
    set "folder=!folder!\!PostFolderName!"
)


:: Check if the folder exists, create it if it doesn't
if not exist "!folder!" (
    mkdir "!folder!"
)

:: Count the number of files in the folder
set filecount=0
for %%f in ("!folder!\*") do (
    set /a filecount += 1
    echo %%f
)
set /a filecount += 1

rem Ensure filecount is always 3 digits 
set "filecount=000%filecount%" 
set "filecount=%filecount:~-4%"

:: Display the number of files
echo Number of files in !folder!: !filecount!

set filename=!PostFolderName!-!filecount!-!year!!month!!day!.md

:: Check if the file exists, create it if it doesn't
REM if not exist "!folder!\!filename!" (
	REM xcopy "archetypes\!PostFolderName!.md" "!folder!" /s /e /y 	
	REM echo copied file to: "!folder!\!PostFolderName!"
	REM ren "!folder!\!PostFolderName!.md" "!filename!"
	REM echo ren "!folder!\!PostFolderName!.md" "!filename!"
    REM ::echo. > "!folder!\!filename!"
    REM echo Created file: "!folder!\!filename!"
REM ) else (
    REM echo File already exists: "!folder!\!filename!"
REM )


@echo off
setlocal

rem Define the source file, target file, and the temporary file
set "sourceFile=archetypes\%PostFolderName%.md"
set "XXXPostCountXXX=%filecount%"
set "tempFile=%folder%\tempFile.md"
set "targetFile=%folder%\%filename%"
set "searchText=YYY-mm-dd hh:mm:ss"

rem Get the current date and time in the format YYYY-MM-DD hh:mm:ss
for /f "tokens=2 delims==" %%I in ('"wmic os get localdatetime /value"') do set "datetime=%%I"
set "currentDateTime=%datetime:~0,4%-%datetime:~4,2%-%datetime:~6,2% %datetime:~8,2%:%datetime:~10,2%:%datetime:~12,2%"

set "currentDateTime=!year!-!month!-!day! !hour!:!minute!:!second!"

if not exist "%targetFile%" (
    rem Replace text in the source file and save it to a temporary file
    REM powershell -command "(Get-Content '%sourceFile%') -replace '%searchText%', '%currentDateTime%' | -replace '%searchText%', '%currentDateTime%' | Set-Content '%tempFile%'"
	
	powershell -command "(Get-Content '%sourceFile%') -replace '%searchText%', '%currentDateTime%' | Set-Content '%tempFile%'; (Get-Content '%tempFile%') -replace 'XXXPostCountXXX', '%filecount%' | Set-Content '%tempFile%'"

    rem Copy the temporary file to the target directory
    xcopy "%tempFile%" "%folder%" /s /e /y
    
    rem Rename the temporary file to the desired filename
    ren "%folder%\tempFile.md" "%filename%"
    
    echo Copied and renamed file to: "%targetFile%"
    echo Created file: "%targetFile%"
    
    rem Clean up temporary file (optional)
    del "%tempFile%"
) else (
    echo File already exists: "%targetFile%"
)

endlocal



pause
