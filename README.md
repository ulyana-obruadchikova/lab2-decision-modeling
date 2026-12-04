# Лабораторная работа №2
**Выполнила:** Обрядчикова Ульяна 3525П1ИН3  
**Вариант:** 2

## 1. Описание системы
Разработана интегрированная система моделирования процессов разработки ПО, состоящая из четырех `.bat`-скриптов. Система позволяет выбрать текстовый редактор для команды (Sublime Text, Atom, Notepad++), проверить знания разработчика в поиске дефектов кода и провести взвешенный сравнительный анализ альтернатив (WSM).

## 2. Листинги модулей

### 2.1. Модуль 1: `chapter1.bat` (Выбор технологий)
Этот модуль задает вопросы о бюджете команды, скорости работы в Windows и организации плагинов. На основе ответов он рассчитывает баллы для трех редакторов и выдает рекомендацию.
*Ключевой участок кода:*
```bat
set "score_sublime=0"
set "score_atom=0"
set "score_npp=0"
echo Вопрос 1: Какой приоритет критичнее при ограниченном бюджете команды?
echo 1. Минимальная стоимость / бесплатная лицензия для всех 8 разработчиков
echo 2. Платная лицензия с расширенной коммерческой поддержкой
echo 3. Тяжёлая кроссплатформенная среда с упором на кастомизацию
choice /c 123 /n
if errorlevel 3 goto q1_c3
if errorlevel 2 goto q1_c2
goto q1_c1
```

### 2.2. Модуль 2: `chapter2.bat` (Инспекция кода)
Модуль показывает три фрагмента кода на Python и просит найти в них дефекты. Ведется подсчет очков и правильных ответов, после чего выводится точность и уровень ревьюера (Junior/Middle/Senior).
*Ключевой участок кода (подсчет процентов и уровня):*
```bat
set /a percentage=correct*100/total

set "reviewer_level=Junior"
if !percentage! geq 50 set "reviewer_level=Middle"
if !percentage! geq 80 set "reviewer_level=Senior"
```

### 2.3. Модуль 3: `chapter3.bat` (Сравнительный анализ WSM)
Пользователь назначает веса критериям (сумма должна быть 100) и оценивает редакторы по 5-балльной шкале. Программа строит матрицу и выбирает победителя по формуле взвешенной суммы.
*Ключевой участок кода:*
```bat
set /a score_s=s_1*w1+s_2*w2+s_3*w3
set /a score_a=a_1*w1+a_2*w2+a_3*w3
set /a score_n=n_1*w1+n_2*w2+n_3*w3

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
```
### 2.4. Главный файл: `lab_system.bat`
Объединяет все три модуля в меню. При выборе пункта 4 запускает все модули по очереди, получает результаты их выполнения через переменные окружения (`endlocal & set` и отложенное раскрытие `!res_...`), выводит итоговую сводку на экран и формирует общий отчет `report.txt`.

## 3. Скриншоты работы системы

### 3.1. Главное меню системы
https://github.com/ulyana-obruadchikova/lab2-decision-modeling/blob/main/photo_menu.png

### 3.2. Работа модуля 1 (Выбор редактора)
https://github.com/ulyana-obruadchikova/lab2-decision-modeling/blob/main/photo_chapter1.png

### 3.3. Работа модуля 2 (Инспекция кода)
https://github.com/ulyana-obruadchikova/lab2-decision-modeling/blob/main/photo_chapter2.png

### 3.4. Работа модуля 3 (Сравнительный анализ)
https://github.com/ulyana-obruadchikova/lab2-decision-modeling/blob/main/photo_chapter3.png

### 3.5. Результат работы системы (Пункт 4)
https://github.com/ulyana-obruadchikova/lab2-decision-modeling/blob/main/photo_lab_system.png
https://github.com/ulyana-obruadchikova/lab2-decision-modeling/blob/main/photo_report.png
