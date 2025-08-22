@echo off
title Ransomware Educativo - Demonstração
mode con: cols=80 lines=20

:: Pasta de teste (para troll)
set "TESTFOLDER=C:\ransomware"

:: Cria e oculta a pasta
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
(
echo @echo off
echo title Restaurando Arquivos
echo set "TESTFOLDER=C:\ransomware"
echo for %%f in ("%TESTFOLDER%\*.locked") do (
echo ren "%%f" "%%~nf.txt"
echo )
echo attrib -h "%TESTFOLDER%"
echo del "%%~f0"
) > "%RESTOREBAT%"

:: Configura para rodar após reinício
reg add HKCU\Software\Microsoft\Windows\CurrentVersion\RunOnce /v RestoreFiles /t REG_SZ /d "%RESTOREBAT%" /f

:: Tela de alerta com cores piscantes e som
setlocal enabledelayedexpansion
for /L %%i in (1,1,10) do (
    if %%i==1 color 0C
    if %%i==2 color 0E
    if %%i==3 color 0A
    if %%i==4 color 09
    if %%i==5 color 0F
    if %%i==6 color 0C
    if %%i==7 color 0E
    if %%i==8 color 0A
    if %%i==9 color 09
    if %%i==10 color 0F

    cls
    echo ==============================================
    echo          ALERTA: Seus arquivos foram
    echo                  "CRIPTÓGRAFADOS"!
    echo ==============================================
    echo.
    echo Restauracão em: !((11-%%i)) segundos
    echo.

    :: Efeito sonoro
    echo ^G
    timeout /t 1 >nul
)
endlocal

echo.
echo Preparando restauracao apos reinicio...
pause
exit
