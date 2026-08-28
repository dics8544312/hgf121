# Скрипт проверки структуры проекта перед деплоем
# Проверяет наличие всех необходимых файлов и папок

Write-Host "=== ПРОВЕРКА СТРУКТУРЫ ПРОЕКТА ===" -ForegroundColor Cyan
Write-Host ""

$errors = @()
$warnings = @()
$success = @()

# Функция проверки файла
function Test-ProjectFile {
    param([string]$Path, [string]$Description)
    
    if (Test-Path $Path) {
        $success += "✓ $Description"
        return $true
    } else {
        $errors += "✗ $Description НЕ НАЙДЕН: $Path"
        return $false
    }
}

# Функция проверки папки
function Test-ProjectFolder {
    param([string]$Path, [string]$Description)
    
    if (Test-Path $Path -PathType Container) {
        $fileCount = (Get-ChildItem $Path -File -Recurse | Where-Object { $_.Name -notlike "*__pycache__*" }).Count
        if ($fileCount -gt 0) {
            $success += "✓ $Description ($fileCount файлов)"
            return $true
        } else {
            $warnings += "⚠ $Description ПУСТА"
            return $false
        }
    } else {
        $errors += "✗ $Description НЕ НАЙДЕНА: $Path"
        return $false
    }
}

Write-Host "Проверка основных файлов..." -ForegroundColor Yellow

# Основные файлы
Test-ProjectFile "main.py" "main.py - точка входа"
Test-ProjectFile "config.py" "config.py - конфигурация"
Test-ProjectFile "requirements.txt" "requirements.txt - зависимости"
Test-ProjectFile "Dockerfile" "Dockerfile"
Test-ProjectFile "docker-compose.yml" "docker-compose.yml"
Test-ProjectFile ".gitignore" ".gitignore"
Test-ProjectFile "__init__.py" "__init__.py в корне"
Test-ProjectFile ".env.example" ".env.example - пример настроек"

Write-Host ""
Write-Host "Проверка папок и модулей..." -ForegroundColor Yellow

# Папки с кодом
Test-ProjectFolder "database" "database/ - работа с БД"
Test-ProjectFolder "handlers" "handlers/ - обработчики команд"
Test-ProjectFolder "middlewares" "middlewares/ - промежуточные обработчики"
Test-ProjectFolder "models" "models/ - модели данных"
Test-ProjectFolder "services" "services/ - бизнес-логика"
Test-ProjectFolder "utils" "utils/ - утилиты"
Test-ProjectFolder "keyboards" "keyboards/ - клавиатуры бота"

Write-Host ""
Write-Host "Проверка __init__.py в модулях..." -ForegroundColor Yellow

# __init__.py в каждом модуле
Test-ProjectFile "database\__init__.py" "database/__init__.py"
Test-ProjectFile "handlers\__init__.py" "handlers/__init__.py"
Test-ProjectFile "middlewares\__init__.py" "middlewares/__init__.py"
Test-ProjectFile "models\__init__.py" "models/__init__.py"
Test-ProjectFile "services\__init__.py" "services/__init__.py"
Test-ProjectFile "utils\__init__.py" "utils/__init__.py"
Test-ProjectFile "keyboards\__init__.py" "keyboards/__init__.py"

Write-Host ""
Write-Host "Проверка критических файлов..." -ForegroundColor Yellow

# Критические файлы модулей
Test-ProjectFile "database\database.py" "database/database.py"
Test-ProjectFile "handlers\start.py" "handlers/start.py"
Test-ProjectFile "handlers\student.py" "handlers/student.py"
Test-ProjectFile "handlers\admin.py" "handlers/admin.py"
Test-ProjectFile "models\user.py" "models/user.py"
Test-ProjectFile "models\task.py" "models/task.py"
Test-ProjectFile "services\ai_service.py" "services/ai_service.py"
Test-ProjectFile "services\user_service.py" "services/user_service.py"
Test-ProjectFile "middlewares\db_middleware.py" "middlewares/db_middleware.py"
Test-ProjectFile "utils\logger.py" "utils/logger.py"
Test-ProjectFile "keyboards\main_keyboards.py" "keyboards/main_keyboards.py"

Write-Host ""
Write-Host "=== РЕЗУЛЬТАТЫ ===" -ForegroundColor Cyan
Write-Host ""

if ($success.Count -gt 0) {
    Write-Host "УСПЕШНО ($($success.Count)):" -ForegroundColor Green
    foreach ($item in $success) {
        Write-Host "  $item" -ForegroundColor Green
    }
    Write-Host ""
}

if ($warnings.Count -gt 0) {
    Write-Host "ПРЕДУПРЕЖДЕНИЯ ($($warnings.Count)):" -ForegroundColor Yellow
    foreach ($item in $warnings) {
        Write-Host "  $item" -ForegroundColor Yellow
    }
    Write-Host ""
}

if ($errors.Count -gt 0) {
    Write-Host "ОШИБКИ ($($errors.Count)):" -ForegroundColor Red
    foreach ($item in $errors) {
        Write-Host "  $item" -ForegroundColor Red
    }
    Write-Host ""
    Write-Host "⚠ ПРОЕКТ НЕ ГОТОВ К ДЕПЛОЮ!" -ForegroundColor Red
    Write-Host "Исправьте ошибки перед загрузкой на GitHub" -ForegroundColor Red
} else {
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "✓ ВСЕ ПРОВЕРКИ ПРОЙДЕНЫ!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Проект готов к деплою на BotHost" -ForegroundColor Green
    Write-Host ""
    Write-Host "Следующие шаги:" -ForegroundColor Cyan
    Write-Host "1. Загрузите проект на GitHub (см. DEPLOY_TO_GITHUB.md)" -ForegroundColor White
    Write-Host "2. В BotHost подключите репозиторий GitHub" -ForegroundColor White
    Write-Host "3. Настройте переменные окружения (.env)" -ForegroundColor White
    Write-Host "4. Запустите деплой" -ForegroundColor White
}

Write-Host ""
pause
