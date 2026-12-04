@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set "points=0"
set "correct=0"
set "total=3"

echo ==================================================
echo   МОДУЛЬ ИНСПЕКЦИИ КОДА (ТЕКСТОВЫЕ РЕДАКТОРЫ)
echo ==================================================
echo Правила: верный ответ +10 очков, неверный -5 очков.
echo.

:: Фрагмент 1: конфигурация/плагин Sublime Text
echo Фрагмент 1 (плагин автосохранения для Sublime Text):
echo 10: def on_modified_async(view):
echo 11:     if view.is_dirty():
echo 12:         return
echo 13:         view.run_command("save")
echo.
echo Какой дефект здесь скрыт?
echo 1. Мёртвое присваивание
echo 2. Недостижимый код после return
echo 3. Утечка ресурса
choice /c 123 /n
if errorlevel 3 goto q1_wrong
if errorlevel 2 goto q1_right
goto q1_wrong

:q1_right
set /a points+=10
set /a correct+=1
echo Верно (+10 очков)! Строка 13 никогда не выполнится из-за return в строке 12.
goto q2_start

:q1_wrong
set /a points-=5
echo Неверно (-5 очков). Правильный ответ: 2.

:q2_start
echo.
echo Фрагмент 2 (модуль расчёта отступов редактора):
echo 20: def calc_tab_width(base_indent):
echo 21:     indent = base_indent
echo 22:     width = indent * 4
echo 23:     return width
echo.
echo Какой дефект здесь скрыт?
echo 1. Магическое число (4)
echo 2. Неинициализированная переменная
echo 3. Отсутствие обработки ошибок
choice /c 123 /n
if errorlevel 3 goto q2_wrong
if errorlevel 2 goto q2_wrong
goto q2_right

:q2_right
set /a points+=10
set /a correct+=1
echo Верно (+10 очков)! Размер табуляции (4) стоит вынести в именованную константу/настройку.
goto q3_start

:q2_wrong
set /a points-=5
echo Неверно (-5 очков). Правильный ответ: 1.

:q3_start
echo.
echo Фрагмент 3 (загрузчик пользовательского словаря):
echo 30: def load_dictionary(path):
echo 31:     f = open(path, "r", encoding="utf-8")
echo 32:     content = f.read()
echo 33:     return content.splitlines()
echo.
echo Какой дефект здесь скрыт?
echo 1. Утечка ресурса (файл не закрывается)
echo 2. Мёртвое присваивание
echo 3. Магическое число
choice /c 123 /n
if errorlevel 3 goto q3_wrong
if errorlevel 2 goto q3_wrong
goto q3_right

:q3_right
set /a points+=10
set /a correct+=1
echo Верно (+10 очков)! Файловый дескриптор не закрыт (лучше использовать with open).
goto summary

:q3_wrong
set /a points-=5
echo Неверно (-5 очков). Правильный ответ: 1.

:summary
echo.
set /a percentage=correct*100/total

set "reviewer_level=Junior"
if !percentage! geq 50 set "reviewer_level=Middle"
if !percentage! geq 80 set "reviewer_level=Senior"

echo === Итоговый отчёт инспекции ===
echo Просмотрено фрагментов: !total!
echo Правильных ответов: !correct! из !total!
echo Точность: !percentage!%%
echo Набрано очков: !points!
echo Уровень ревьюера: !reviewer_level!

pause
set "_l=!reviewer_level!"
set "_p=!percentage!"
set "_pt=!points!"
endlocal & (
    if not "%~1"=="" set "%~1=%_l%"
    if not "%~2"=="" set "%~2=%_p%"
    if not "%~3"=="" set "%~3=%_pt%"
)
exit /b 0
