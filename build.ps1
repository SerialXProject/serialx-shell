#!pwsh

pyinstaller --onefile src\main.py

Remove-Item main.spec -Force
Remove-Item build -Recurse -Force