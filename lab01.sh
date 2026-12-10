#!/usr/bin/env bash
# Відтворює кроки 1, 3–6 лабораторної роботи №1.
set -euo pipefail
cd "$(dirname "$0")"

echo "### Крок 1. Середовище"
bash --version | head -1
pwd
whoami

echo "### Крок 3. Структура каталогів"
mkdir -p data backup reports
ls -la

echo "### Крок 4. Робота з файлами"
echo "перший запис" > data/readings.txt
cp data/readings.txt backup/readings-copy.txt
mv backup/readings-copy.txt backup/readings-renamed.txt
ls -la data backup

cat > data/measurements.txt <<'EOF'
12.5 sensor-a
14.0 sensor-b
11.2 sensor-a
13.8 sensor-b
10.9 sensor-a
EOF
cat data/measurements.txt

echo "### Крок 5. Конвеєри та фільтри"
echo "--- sort";             cat data/measurements.txt | sort
echo "--- grep sensor-a";    cat data/measurements.txt | grep sensor-a
echo "--- wc -l";            cat data/measurements.txt | wc -l
echo "--- значення sort -n"; cat data/measurements.txt | cut -d' ' -f1 | sort -n
echo "--- максимум";         cat data/measurements.txt | cut -d' ' -f1 | sort -n | tail -1
echo "--- датчики";          cat data/measurements.txt | cut -d' ' -f2 | sort | uniq

echo "### Крок 6. Звіт"
{
  echo "=== Відсортовані значення ==="
  cat data/measurements.txt | sort -n
  echo "=== Кількість рядків ==="
  cat data/measurements.txt | wc -l
} > reports/report.txt
cat reports/report.txt
