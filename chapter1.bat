@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set "score_sublime=0"
set "score_atom=0"
set "score_npp=0"

echo ==================================================
echo   МОДУЛЬ ВЫБОРА ТЕХНОЛОГИЙ (ТЕКСТОВЫЕ РЕДАКТОРЫ)
echo ==================================================
echo Контекст: команда из 8 человек, ограниченный бюджет.
echo Варианты: Sublime Text, Atom, Notepad++
echo.

echo Вопрос 1: Какой приоритет критичнее при ограниченном бюджете команды?
echo 1. Минимальная стоимость / бесплатная лицензия для всех 8 разработчиков
echo 2. Платная лицензия с расширенной коммерческой поддержкой
echo 3. Тяжёлая кроссплатформенная среда с упором на кастомизацию
choice /c 123 /n
if errorlevel 3 goto q1_c3
if errorlevel 2 goto q1_c2
goto q1_c1

:q1_c1
set /a score_npp+=30
set /a score_atom+=20
set /a score_sublime+=10
goto q2_start

:q1_c2
set /a score_sublime+=30
set /a score_npp+=15
set /a score_atom+=10
goto q2_start

:q1_c3
set /a score_atom+=25
set /a score_sublime+=20
set /a score_npp+=10
goto q2_start

:q2_start
echo.
echo Вопрос 2: Что важнее для повседневной работы в Windows?
echo 1. Мгновенный запуск и низкое потребление памяти на слабых ПК
echo 2. Баланс скорости и удобных плагинов/навигации
echo 3. Глубокая расширяемость через пакеты интерфейса
choice /c 123 /n
if errorlevel 3 goto q2_c3
if errorlevel 2 goto q2_c2
goto q2_c1

:q2_c1
set /a score_npp+=35
set /a score_sublime+=25
set /a score_atom+=5
goto q3_start

:q2_c2
set /a score_sublime+=30
set /a score_npp+=25
set /a score_atom+=15
goto q3_start

:q2_c3
set /a score_atom+=30
set /a score_sublime+=20
set /a score_npp+=10
goto q3_start

:q3_start
echo.
echo Вопрос 3: Как организована работа с плагинами и конфигами?
echo 1. Простые готовые плагины и быстрая настройка без лишних затрат
echo 2. Быстрый поиск по файлам и стабильные расширения
echo 3. Множество готовых пакетов и тем оформления
choice /c 123 /n
if errorlevel 3 goto q3_c3
if errorlevel 2 goto q3_c2
goto q3_c1

:q3_c1
set /a score_npp+=35
set /a score_atom+=15
set /a score_sublime+=15
goto calc_result

:q3_c2
set /a score_sublime+=35
set /a score_npp+=20
set /a score_atom+=15
goto calc_result

:q3_c3
set /a score_atom+=35
set /a score_sublime+=20
set /a score_npp+=10
goto calc_result

:calc_result
set "rec_tech=Notepad++"
set /a best_score=!score_npp!

if !score_sublime! gtr !best_score! (
    set "rec_tech=Sublime Text"
    set /a best_score=!score_sublime!
)
if !score_atom! gtr !best_score! (
    set "rec_tech=Atom"
    set /a best_score=!score_atom!
)

echo.
echo === Результаты подбора редактора ===
echo Notepad++    : !score_npp! баллов
echo Sublime Text : !score_sublime! баллов
echo Atom         : !score_atom! баллов
echo Рекомендация : !rec_tech!
echo.

pause
set "_tmp=!rec_tech!"
endlocal & if not "%~1"=="" set "%~1=%_tmp%"
exit /b 0
