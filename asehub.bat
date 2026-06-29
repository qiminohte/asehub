@echo off
chcp 65001 >nul
rem Gerado pelo FlatDrop. Corpo em ASCII (CMD + chcp nao lida com acento no .bat).
rem Ajuste o caminho do run.py abaixo se mudar de maquina.
set "FLATDROP=C:\Users\alexk\Arquiteturas\FlatDrop\flatdrop\run.py"

python "%FLATDROP%" --root "C:/Users/alexk/Artista/asehub" --name "asehub"

echo.
pause
