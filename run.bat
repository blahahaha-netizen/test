@echo off
title Ransomware Educativo - Demonstração
color 0C
mode con: cols=80 lines=20

:: Pasta de teste
set "TESTFOLDER=C:\RansomTest"

:: Oculta a pasta
if not exist "%TESTFOLDER%" mkdir "%TESTFOLDER%"
attrib +h "%TESTFOLDER%"

:: Cria arquivos de teste
if not exist "%TESTFOLDER%\arquivo1.txt" echo Arquivo 1 > "%TESTFOLDER%\arquivo1.txt"
if not exist "%TESTFOLDER%\arquivo2.txt" echo Arquivo 2 > "%TESTFOLDER%\arquivo2.txt"
if not exist "%TESTFOLDER%\arquivo3.txt" echo Arquivo 3 > "%TESTFOLDER%\arquivo3.txt"

:: Criptografa arquivos (simulação)
for %%f in ("%TESTFOLDER%\*.*") do (
    echo CRIPTOGRAFADO > "%%f"
    ren "%%f" "%%~nf.locked"
)

:: Cria restore.bat temporário
set "RESTOREBAT=%TEMP%\restore_after_reboot.bat"
echo @echo off > "%RESTOREBAT%"
echo for %%f in ("%TESTFOLDER%\*.locked") do ( >> "%RESTOREBAT%"
echo ren "%%f" "%%~nf.txt" >> "%RESTOREBAT%"
echo ) >> "%RESTOREBAT%"
echo attrib -h "%TESTFOLDER%" >> "%RESTOREBAT%"
echo del "%RESTOREBAT%" >> "%RESTOREBAT%"

:: Configura para rodar após reinício
reg add HKCU\Software\Microsoft\Windows\CurrentVersion\RunOnce /v RestoreFiles /t REG_SZ /d "%RESTOREBAT%" /f

:: Tela de alerta com contagem regressiva
cls
echo ==============================================
echo          ALERTA: Seus arquivos foram
echo                  "CRIPTÓGRAFADOS"!
echo ==============================================
echo.
echo Eles serao restaurados automaticamente
echo apos reiniciar o PC.
echo.

:: Con
