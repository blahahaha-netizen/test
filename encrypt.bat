@echo off
title Ransomware Educativo
color 0C

:: Pasta de teste
set "TESTFOLDER=C:\RansomTest"

:: Oculta a pasta
if not exist "%TESTFOLDER%" mkdir "%TESTFOLDER%"
attrib +h "%TESTFOLDER%"

:: Cria arquivos de teste se não existirem
if not exist "%TESTFOLDER%\arquivo1.txt" echo Arquivo 1 > "%TESTFOLDER%\arquivo1.txt"
if not exist "%TESTFOLDER%\arquivo2.txt" echo Arquivo 2 > "%TESTFOLDER%\arquivo2.txt"
if not exist "%TESTFOLDER%\arquivo3.txt" echo Arquivo 3 > "%TESTFOLDER%\arquivo3.txt"

:: Criptografa todos os arquivos (simulado)
for %%f in ("%TESTFOLDER%\*.*") do (
    echo CRIPTOGRAFADO > "%%f"
    ren "%%f" "%%~nf.locked"
)

:: Cria script de restauração para rodar após reinício
set "RESTOREBAT=%TEMP%\restore_after_reboot.bat"
echo @echo off > "%RESTOREBAT%"
echo for %%f in ("%TESTFOLDER%\*.locked") do ( >> "%RESTOREBAT%"
echo ren "%%f" "%%~nf.txt" >> "%RESTOREBAT%"
echo ) >> "%RESTOREBAT%"
echo attrib -h "%TESTFOLDER%" >> "%RESTOREBAT%"
echo del "%RESTOREBAT%" >> "%RESTOREBAT%"

:: Adiciona no RunOnce para executar após reinício
reg add HKCU\Software\Microsoft\Windows\CurrentVersion\RunOnce /v RestoreFiles /t REG_SZ /d "%RESTOREBAT%" /f

echo.
echo ================================
echo ALERTA: Seus arquivos foram "criptografados"!
echo Eles serão restaurados automaticamente após reiniciar o PC.
echo Pasta de teste: %TESTFOLDER%
echo ================================
pause
exit
