#!/bin/bash

echo "===== ЛАБОРАТОРНА РОБОТА №5 ====="
echo ""

REPO_URL="https://github.com/anton1113/bu-devops-spring-sandbox.git"
PROJECT_DIR="bu-devops-spring-sandbox"
TIMEOUT_SECONDS=30

echo "1. КЛОНУВАННЯ РЕПОЗИТОРІЮ..."
if [ -d "$PROJECT_DIR" ]; then
    echo "Видаляю стару директорію..."
    rm -rf "$PROJECT_DIR"
fi

git clone "$REPO_URL"
cd "$PROJECT_DIR" || exit 1

echo ""
echo "2. ЗБІРКА ПРОЕКТУ (Maven)..."
mvn clean package -DskipTests

echo ""
echo "3. ЗАПУСК ДОДАТКУ (таймаут ${TIMEOUT_SECONDS}с)..."
JAR_FILE=$(find target -name "*.jar" -not -name "*-sources.jar" | head -n 1)
if [ -n "$JAR_FILE" ]; then
    timeout "$TIMEOUT_SECONDS" java -jar "$JAR_FILE"
else
    echo "JAR файл не знайдено!"
fi

echo ""
echo "4. ЧИЩЕННЯ..."
cd ..
rm -rf "$PROJECT_DIR"

echo ""
echo "===== ВИКОНАНО ====="
