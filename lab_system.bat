@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set "res_tech=Не определено"
set "res_level=Не определён"
set "res_acc=0"
set "res_points=0"
set "res_winner=Не определён"

:menu
cls
echo ========================================================
echo   СИСТЕМА МОДЕЛИРОВАНИЯ ПРОЦЕССОВ РАЗРАБОТКИ ПО
echo   Вариант 2: Выбор текстового редактора (8 чел., бюджет)
echo ========================================================
echo.
echo 1. Модуль выбора технологий
echo 2. Модуль инспекции кода
echo 3. Модуль сравнительного анализа
echo 4. Запустить все модули последовательно
echo 5. Выход
echo.
set /p choice="Ваш выбор: "

if "%choice%"=="1" goto run_m1
if "%choice%"=="2" goto run_m2
if "%choice%"=="3" goto run_m3
if "%choice%"=="4" goto run_all
if "%choice%"=="5" goto exit_app

echo Некорректный выбор. Попробуйте снова.
timeout /t 1 >nul
goto menu

:run_m1
call "%~dp0chapter1.bat" _out_tech
if defined _out_tech set "res_tech=!_out_tech!"
goto menu

:run_m2
call "%~dp0chapter2.bat" _out_level _out_acc _out_points
if defined _out_level set "res_level=!_out_level!"
if defined _out_acc set "res_acc=!_out_acc!"
if defined _out_points set "res_points=!_out_points!"
goto menu

:run_m3
call "%~dp0chapter3.bat" _out_winner
if defined _out_winner set "res_winner=!_out_winner!"
goto menu

:run_all
call "%~dp0chapter1.bat" _out_tech
if defined _out_tech set "res_tech=!_out_tech!"

call "%~dp0chapter2.bat" _out_level _out_acc _out_points
if defined _out_level set "res_level=!_out_level!"
if defined _out_acc set "res_acc=!_out_acc!"
if defined _out_points set "res_points=!_out_points!"

call "%~dp0chapter3.bat" _out_winner
if defined _out_winner set "res_winner=!_out_winner!"

echo.
echo ========================================================
echo   ИТОГОВЫЙ ОТЧЁТ СИСТЕМЫ
echo ========================================================
echo Рекомендация по выбору технологии : !res_tech!
echo Уровень ревьюера                  : !res_level! ^(точность: !res_acc!%%, очки: !res_points!^)
echo Победитель сравнительного анализа : !res_winner!
echo ========================================================

(
    echo ========================================================
    echo   ИТОГОВЫЙ ОТЧЁТ СИСТЕМЫ МОДЕЛИРОВАНИЯ ПРОЦЕССОВ РАЗРАБОТКИ ПО
    echo   Вариант 2: Выбор текстового редактора
    echo ========================================================
    echo Дата/время формирования: %date% %time%
    echo.
    echo 1. Рекомендация по выбору технологии ^(Модуль 1^): !res_tech!
    echo 2. Уровень ревьюера ^(Модуль 2^): !res_level! ^(точность: !res_acc!%%, очки: !res_points!^)
    echo 3. Победитель сравнительного анализа ^(Модуль 3^): !res_winner!
    echo ========================================================
) > "%~dp0report.txt"

echo.
echo Итоговый отчёт сохранён в файл: report.txt
pause
goto menu

:exit_app
endlocal
exit /b 0
