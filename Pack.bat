@echo off
setlocal enabledelayedexpansion

:: ============================================================
:: CONFIGURATION - Edit these values
:: ============================================================
set "FILES=Config\loot.xml"
:: ============================================================

:: Read Name and Version from ModInfo.xml
for /f "delims=" %%a in ('powershell -Command "(Select-Xml -Path 'ModInfo.xml' -XPath '//Name').Node.value"') do set "FOLDER_NAME=%%a"
for /f "delims=" %%a in ('powershell -Command "(Select-Xml -Path 'ModInfo.xml' -XPath '//Version').Node.value"') do set "VERSION=%%a"

set "ZIP_NAME=%FOLDER_NAME%-v%VERSION%"

echo Mod Name: %FOLDER_NAME%
echo Version:  %VERSION%
echo Output:   %ZIP_NAME%.zip
echo.

:: Create the output folder
mkdir "%FOLDER_NAME%"

:: Copy each file, preserving folder structure
for %%f in (%FILES%) do (
    if exist "%%f" (
        xcopy "%%f" "%FOLDER_NAME%\%%f*" /i /y
        echo Copied: %%f
    ) else (
        echo WARNING: %%f not found, skipping.
    )
)

:: Also include ModInfo.xml automatically
copy "ModInfo.xml" "%FOLDER_NAME%\ModInfo.xml"
echo Copied: ModInfo.xml

:: Zip the folder
powershell -Command "Compress-Archive -Path '%FOLDER_NAME%' -DestinationPath '%ZIP_NAME%.zip' -Force"

:: Cleanup temp folder
rmdir /s /q "%FOLDER_NAME%"

echo.
echo Done! Created %ZIP_NAME%.zip
pause