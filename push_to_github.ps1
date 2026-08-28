# Скрипт для загрузки проекта в GitHub
# Убедитесь что Git установлен: git --version

Write-Host "=== Загрузка Math Tutor Bot в GitHub ===" -ForegroundColor Cyan
Write-Host ""

# Проверка Git
try {
    $gitVersion = git --version
    Write-Host "✓ Git установлен: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Git не установлен!" -ForegroundColor Red
    Write-Host "Скачайте Git с https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "После установки перезапустите PowerShell и запустите этот скрипт снова" -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host ""

# Переход в директорию проекта
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

Write-Host "Текущая директория: $(Get-Location)" -ForegroundColor Gray
Write-Host ""

# Проверка репозитория
if (-not (Test-Path ".git")) {
    Write-Host "Инициализация Git репозитория..." -ForegroundColor Yellow
    git init
    Write-Host "✓ Git инициализирован" -ForegroundColor Green
} else {
    Write-Host "✓ Git репозиторий уже существует" -ForegroundColor Green
}

Write-Host ""

# Добавление remote (если не существует)
$remoteUrl = "https://github.com/dics8544312/hgf12.git"
$existingRemote = git remote get-url origin 2>$null

if ($existingRemote -ne $remoteUrl) {
    Write-Host "Настройка удаленного репозитория..." -ForegroundColor Yellow
    
    if ($existingRemote) {
        git remote remove origin
    }
    
    git remote add origin $remoteUrl
    Write-Host "✓ Remote настроен: $remoteUrl" -ForegroundColor Green
} else {
    Write-Host "✓ Remote уже настроен: $remoteUrl" -ForegroundColor Green
}

Write-Host ""

# Проверка статуса
Write-Host "Проверка файлов для коммита..." -ForegroundColor Yellow
$status = git status --short

if ($status) {
    Write-Host "Найдены изменения:" -ForegroundColor Cyan
    Write-Host $status -ForegroundColor Gray
} else {
    Write-Host "Нет новых изменений" -ForegroundColor Yellow
}

Write-Host ""

# Добавление файлов
Write-Host "Добавление файлов в Git..." -ForegroundColor Yellow
git add .

Write-Host "✓ Файлы добавлены" -ForegroundColor Green
Write-Host ""

# Создание коммита
$commitMessage = "Add all project files and fix module imports"
Write-Host "Создание коммита: '$commitMessage'" -ForegroundColor Yellow

git commit -m $commitMessage

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Коммит создан" -ForegroundColor Green
} else {
    Write-Host "! Коммит не создан (возможно нет изменений)" -ForegroundColor Yellow
}

Write-Host ""

# Установка ветки main
Write-Host "Проверка ветки..." -ForegroundColor Yellow
$currentBranch = git branch --show-current

if ($currentBranch -ne "main") {
    Write-Host "Переключение на ветку main..." -ForegroundColor Yellow
    git branch -M main
    Write-Host "✓ Ветка установлена: main" -ForegroundColor Green
} else {
    Write-Host "✓ Текущая ветка: main" -ForegroundColor Green
}

Write-Host ""

# Отправка на GitHub
Write-Host "Отправка на GitHub..." -ForegroundColor Yellow
Write-Host "Это может занять некоторое время..." -ForegroundColor Gray
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "✓ УСПЕШНО ЗАГРУЖЕНО НА GITHUB!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Следующие шаги:" -ForegroundColor Cyan
    Write-Host "1. Перейдите на https://github.com/dics8544312/hgf12" -ForegroundColor White
    Write-Host "2. Убедитесь что видны все папки (database, handlers, models и т.д.)" -ForegroundColor White
    Write-Host "3. Зайдите в BotHost и нажмите 'Deploy' или 'Redeploy'" -ForegroundColor White
    Write-Host "4. Дождитесь завершения деплоя" -ForegroundColor White
    Write-Host "5. Проверьте логи - ошибка 'ModuleNotFoundError' должна исчезнуть" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "✗ Ошибка при отправке на GitHub" -ForegroundColor Red
    Write-Host ""
    Write-Host "Возможные причины:" -ForegroundColor Yellow
    Write-Host "- Нужна авторизация в Git (git config --global user.name / user.email)" -ForegroundColor White
    Write-Host "- Нет доступа к репозиторию (нужен personal access token)" -ForegroundColor White
    Write-Host "- Проблемы с интернетом" -ForegroundColor White
    Write-Host ""
    Write-Host "Настройка авторизации:" -ForegroundColor Cyan
    Write-Host "1. Укажите имя: git config --global user.name 'Ваше имя'" -ForegroundColor White
    Write-Host "2. Укажите email: git config --global user.email 'your@email.com'" -ForegroundColor White
    Write-Host "3. Создайте Personal Access Token на GitHub:" -ForegroundColor White
    Write-Host "   https://github.com/settings/tokens" -ForegroundColor White
    Write-Host "4. Используйте токен вместо пароля при push" -ForegroundColor White
    Write-Host ""
}

pause
