@echo off
echo ========================================
echo Установка зависимостей для Math Tutor Bot
echo ========================================
echo.

REM Переходим в папку проекта
cd /d "%~dp0"

REM Активируем виртуальное окружение
echo Активация виртуального окружения...
call venv\Scripts\activate.bat

REM Обновляем pip
echo.
echo Обновление pip...
python -m pip install --upgrade pip

REM Устанавливаем зависимости
echo.
echo Установка зависимостей...
pip install aiogram==3.4.1
pip install sqlalchemy==2.0.25
pip install asyncpg==0.29.0
pip install alembic==1.13.1
pip install python-dotenv==1.0.0
pip install openai==1.10.0
pip install pydantic==2.5.3
pip install pydantic-settings==2.1.0

echo.
echo ========================================
echo Установка завершена!
echo ========================================
echo.
echo Проверьте установку командой:
echo python test_connection.py
echo.
pause
