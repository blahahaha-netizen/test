@echo off
title Ransomware Educativo - Restaurando Arquivos
color 0A

:: Pasta de teste
set "TESTFOLDER=C:\RansomTest"

:: Restaura todos os arquivos .locked para .txt
for %%f in ("%TESTFOLDER%\*.locked") do (
    ren "%%f" "%%~nf.txt"
    echo Arquivo restaurado: %%~nf.txt
)

:: Remove atributo de oculto da pasta
attrib -h "%TESTFOLDER%"

:: Apaga este script temporário (ele está no %TEMP%)
del "%~f0"

echo.
echo Todos os arquivos de teste foram restaurados com sucesso!
pause
exit
