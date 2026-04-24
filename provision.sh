#!/usr/bin/env bash
set -e

# 1. Установка пакета (nginx)
apt-get update -y
apt-get install -y nginx

# 2. Создание тестовой страницы с ФИО/группой/датой
cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head><meta charset="utf-8"><title>DZ1 IaC</title></head>
<body>
  <h1>Домашнее задание 1 — Основы виртуализации</h1>
  <p><b>ФИО:</b> Баженов Кирилл Юрьевич</p>
  <p><b>Группа:</b> XXX-YY</p>
  <p><b>Дата:</b> $(date '+%Y-%m-%d %H:%M:%S')</p>
  <p><b>Hostname:</b> $(hostname)</p>
</body>
</html>
EOF

# Запуск и включение автозагрузки сервиса
systemctl enable nginx
systemctl restart nginx

echo "Provisioning finished."