@echo off
title BACKUP SHORTCUT

set "SOURCE=D:\Shortcut"
set "DEST=\\192.168.1.250\data\IM\shortcut"
set "LOGDIR=\\192.168.1.250\data\IM\log_backup"
set "LOGFILE=%LOGDIR%\backup_data.log"

:: Membuat folder tujuan jika belum ada
if not exist "%DEST%\" mkdir "%DEST%"

:: Membuat folder log jika belum ada
if not exist "%LOGDIR%\" mkdir "%LOGDIR%"

:: Menjalankan backup
robocopy "%SOURCE%" "%DEST%" /E /XO /Z /J /R:3 /W:5 /MT:8 /COPY:DAT /DCOPY:DAT /NP /TEE /LOG+:"%LOGFILE%"

exit /b