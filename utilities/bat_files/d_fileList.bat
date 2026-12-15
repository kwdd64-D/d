@echo off
set ROOT=D:\d
set OUT=D:\d\docs\d_files.md
chcp 65001 > nul

echo # d - File List > "%OUT%"
echo. >> "%OUT%"
echo Generated: %date% %time% >> "%OUT%"
echo. >> "%OUT%"
echo ``` >> "%OUT%"

tree "%ROOT%" /F /A | findstr /V "\.import" >> "%OUT%"

echo ``` >> "%OUT%"
echo Done! d_files.md.
pause

""D:\d""
