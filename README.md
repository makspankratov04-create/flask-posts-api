# Flask + PostgreSQL API

Простой REST API для управления записями (posts) с использованием Flask и PostgreSQL.

## Результаты работы

- Создан REST API на Python (Flask) с подключением к PostgreSQL.
- Реализованы три эндпоинта:
  - `GET /` — получение всех записей из таблицы `posts` (сортировка по убыванию ID).
  - `POST /posts/add` — добавление новой записи (поля `title`, `anons`, `full_text`).
  - `DELETE /posts/<id>` — удаление записи по ID.
- База данных `node_api` создана в pgAdmin, таблица `posts` работает корректно.
- Тестирование через Thunder Client подтвердило работоспособность.

## Требования

- Python 3.8 или выше
- PostgreSQL (установленный и запущенный)

