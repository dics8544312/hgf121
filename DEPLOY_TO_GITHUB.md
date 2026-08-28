# Инструкция по загрузке проекта в GitHub

## Проблема
Хостинг BotHost не может найти модули проекта, потому что они не загружены в GitHub репозиторий.

## Решение

### Вариант 1: Использовать GitHub Desktop (Самый простой)

1. **Скачайте и установите GitHub Desktop:**
   - Перейдите на https://desktop.github.com/
   - Скачайте и установите приложение

2. **Откройте проект:**
   - Запустите GitHub Desktop
   - File → Add Local Repository
   - Выберите папку: `d:\math-tutor`
   - Если появится ошибка "не Git репозиторий", нажмите "Create a repository" и затем "Initialize Git LFS"

3. **Подключите к GitHub:**
   - Repository → Repository settings
   - В поле "Remote" добавьте ваш репозиторий: `https://github.com/dics8544312/hgf12`

4. **Загрузите файлы:**
   - В левой панели увидите все изменения
   - Убедитесь что выбраны все важные файлы:
     - ✅ database/
     - ✅ handlers/
     - ✅ middlewares/
     - ✅ models/
     - ✅ services/
     - ✅ utils/
     - ✅ keyboards/
     - ✅ main.py
     - ✅ config.py
     - ✅ requirements.txt
     - ✅ Dockerfile
     - ✅ docker-compose.yml
     - ✅ __init__.py
   - В поле "Summary" напишите: "Add all project files"
   - Нажмите "Commit to main"
   - Нажмите "Push origin"

### Вариант 2: Использовать Git в командной строке

1. **Установите Git:**
   - Перейдите на https://git-scm.com/download/win
   - Скачайте и установите Git for Windows
   - Перезапустите PowerShell

2. **Откройте PowerShell в папке проекта:**
   ```powershell
   cd d:\math-tutor
   ```

3. **Инициализируйте Git (если не инициализирован):**
   ```powershell
   git init
   ```

4. **Добавьте удаленный репозиторий:**
   ```powershell
   git remote add origin https://github.com/dics8544312/hgf12.git
   ```

5. **Добавьте все файлы:**
   ```powershell
   git add .
   ```

6. **Создайте коммит:**
   ```powershell
   git commit -m "Add all project files and fix module imports"
   ```

7. **Загрузите на GitHub:**
   ```powershell
   git push -u origin main
   ```
   
   Если будет ошибка с main/master, попробуйте:
   ```powershell
   git branch -M main
   git push -u origin main
   ```

### Вариант 3: Использовать веб-интерфейс GitHub (Долго, но без установки)

1. Перейдите на https://github.com/dics8544312/hgf12
2. Нажмите "Add file" → "Upload files"
3. Перетащите ВСЕ папки и файлы (кроме venv, __pycache__, .env)
4. Нажмите "Commit changes"

**ВАЖНО:** Веб-интерфейс не поддерживает загрузку вложенных папок хорошо, поэтому рекомендую Вариант 1 или 2.

## После загрузки

1. Перейдите в BotHost
2. Нажмите "Deploy" или "Redeploy" для вашего бота
3. Дождитесь завершения деплоя
4. Проверьте логи - ошибка `ModuleNotFoundError: No module named 'database'` должна исчезнуть

## Проверка что файлы загружены

1. Откройте https://github.com/dics8544312/hgf12
2. Убедитесь что видны папки:
   - database/
   - handlers/
   - middlewares/
   - models/
   - services/
   - utils/
   - keyboards/
3. Проверьте что есть файлы:
   - main.py
   - config.py
   - requirements.txt
   - Dockerfile
   - __init__.py

## Что НЕ нужно загружать

- ❌ venv/ (виртуальное окружение)
- ❌ __pycache__/ (кеш Python)
- ❌ .env (секретные данные - уже в .gitignore)
- ❌ *.log (логи)
- ❌ *.db, *.sqlite3 (локальная БД)

Эти файлы уже в .gitignore и автоматически игнорируются.
