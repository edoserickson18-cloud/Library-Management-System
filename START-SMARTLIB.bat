@echo off
setlocal
cd /d "%~dp0"
if exist "%JAVA_HOME%\bin\java.exe" (
  "%JAVA_HOME%\bin\java.exe" -jar "dist\SmartLib.jar"
) else (
  java -jar "dist\SmartLib.jar"
)
if errorlevel 1 (
  echo.
  echo SmartLib could not start. Open the SMARTLIB CLEAN START project in NetBeans and select Run.
  pause
)
endlocal
