@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ==================================================
echo   МОДУЛЬ СРАВНИТЕЛЬНОГО АНАЛИЗА (WSM)
echo ==================================================
echo Альтернативы: Sublime Text, Atom, Notepad++
echo.

echo Назначьте веса критериям (сумма должна быть равна 100):
set /p w1="Вес критерия 1 (Скорость работы): "
set /p w2="Вес критерия 2 (Наличие плагинов): "
set /p w3="Вес критерия 3 (Стоимость лицензии / бюджет): "

set /a total_weight=w1+w2+w3
if "!total_weight!" neq "100" (
    echo.
    echo Ошибка: сумма весов равна !total_weight!, а должна быть равна 100!
    pause
    exit /b 1
)

echo.
echo Оцените альтернативы по шкале от 1 до 5:
echo --- Sublime Text ---
set /p s_1="Sublime Text — Скорость работы (1-5): "
set /p s_2="Sublime Text — Наличие плагинов (1-5): "
set /p s_3="Sublime Text — Стоимость лицензии (1-5): "

echo --- Atom ---
set /p a_1="Atom — Скорость работы (1-5): "
set /p a_2="Atom — Наличие плагинов (1-5): "
set /p a_3="Atom — Стоимость лицензии (1-5): "

echo --- Notepad++ ---
set /p n_1="Notepad++ — Скорость работы (1-5): "
set /p n_2="Notepad++ — Наличие плагинов (1-5): "
set /p n_3="Notepad++ — Стоимость лицензии (1-5): "

set /a score_s=s_1*w1+s_2*w2+s_3*w3
set /a score_a=a_1*w1+a_2*w2+a_3*w3
set /a score_n=n_1*w1+n_2*w2+n_3*w3

echo.
echo === Матрица решений (WSM) ===
echo Критерий           ^| Вес ^| Sublime Text ^| Atom ^| Notepad++
echo -------------------+-----+--------------+------+----------
echo Скорость работы    ^| %w1%  ^| %s_1%          ^| %a_1%    ^| %n_1%
echo Наличие плагинов   ^| %w2%  ^| %s_2%          ^| %a_2%    ^| %n_2%
echo Стоимость лицензии ^| %w3%  ^| %s_3%          ^| %a_3%    ^| %n_3%
echo -------------------+-----+--------------+------+----------
echo ИТОГО (S)          ^| 100 ^| !score_s!          ^| !score_a!    ^| !score_n!
echo.

set "winner=Sublime Text"
set /a best_wsm=!score_s!

if !score_a! gtr !best_wsm! (
    set "winner=Atom"
    set /a best_wsm=!score_a!
)
if !score_n! gtr !best_wsm! (
    set "winner=Notepad++"
    set /a best_wsm=!score_n!
)

echo Победитель: !winner!
pause
set "_w=!winner!"
endlocal & if not "%~1"=="" set "%~1=%_w%"
exit /b 0
