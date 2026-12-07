# ПМ.07 - Вариант 08

Спортивный клуб.
Debian 12, PostgreSQL 16.

## Файлы

- input.sql - исходные данные
- create-db.sql - создание баз и ролей
- setup.sql - настройка прав
- verify.sql - проверка данных
- run.sh - обслуживание базы
- run-test.sh - проверка отказа
- run-warn.sh - проверка предупреждения
- config.env.example - пример настроек
- config-test.env - тестовые настройки
- crontab.txt - расписание
- backups - резервная копия
- logs - логи
- out - результаты
- journal.md - журнал проверок

## Запуск

Создать базы и роли через create-db.sql.
Загрузить input.sql и setup.sql от admin.
Скопировать config.env.example в config.env.
Создать auth/pgpass со своими данными.
Установить права 600 на pgpass.

bash run.sh

Скрипт выполняет VACUUM ANALYZE.
Результат находится в out/vacuum.txt.
Журнал находится в logs/run.log.
При длительности от 2 секунд выводится WARN.

Запуск по cron каждый понедельник в 03:00.
