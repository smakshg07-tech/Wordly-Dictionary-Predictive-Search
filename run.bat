@echo off
REM Compiles and starts the Dictionary application (Windows). Double-click or run from the project folder.
if not exist bin mkdir bin
dir /s /b src\*.java > sources.txt
javac -encoding UTF-8 -cp "lib\*" -d bin @sources.txt
if errorlevel 1 (
    echo Compilation failed.
    pause
    exit /b 1
)
del sources.txt
java -cp "bin;lib\*" com.dictionary.Main
pause
