# DZ1 — Основы виртуализации (Vagrant + nginx)

## Зависимости
- VirtualBox 7.x
- Vagrant 2.4.x

## Запуск с нуля
1. `git clone <URL репозитория>`
2. `cd dz1-iac`
3. `vagrant up`

## Проверка
- `vagrant status` — VM в состоянии running
- `vagrant ssh` — вход в VM
- `curl -I http://127.0.0.1:8080` — ответ 200 OK от nginx
- Открыть в браузере: http://localhost:8080

## Остановка / удаление
- `vagrant halt` — выключить VM
- `vagrant destroy -f` — полностью удалить VM