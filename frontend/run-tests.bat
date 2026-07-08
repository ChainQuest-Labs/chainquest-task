@echo off
cd /d "%~dp0"
call node_modules\.bin\vitest.cmd run
