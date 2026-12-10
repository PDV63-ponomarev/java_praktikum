-- добавление данных
-- INSERT

-- добавление данных в таблицу clients с помощью команды INSERT
INSERT INTO clients (name, phone, email)
VALUES ('Bob', '88005553535', 'email@mail.com');

/*
 Такая структура добавляет в тублицу новую строку.
 в INTO указывается целевая таблица и список столбоцв. Он определяет, в какой столбец
 новой строки будут заносится строки. Значение для столбцов с индентификатором клиента (первичный ключ)
 генерируется автоматические, поэтому в инструкции его не указывают
 Если список столбцов не указан, он формируется автоматически слева направо.
 Те столбцы, которы не были перечислены в списке или значения для которых не переданы,
 получают значения по умолчанию или NULL
 */

INSERT INTO clients (name, phone, email)
VALUES ('Bob', '88005553535', 'email@mail.com')
ON CONFLICT DO NOTHING; -- если ошибка, не делай ничего
 -- Если возникает конфликт, например ид заднято или несоответствует значения, то ничего не произойдет


INSERT INTO clients (id, name, phone, email)
VALUES (1, 'Bob', '88005553535', 'email@mail.com')
ON CONFLICT (id)
DO UPDATE SET name = EXCLUDED.name,
    phone = EXCLUDED.phone,
    email = EXCLUDED.email;
-- если ошибка в ID (дубликат), то обновит-перезапишет строку с id на новые значения


/*
 Подзапросы внутри INSERT
 */
-- добавить в таблицу данные из другой таблицы, если они старше 2020 года.
-- главное чтобы количество столбцов и их атрибуты совпадали
INSERT INTO old_orders (id, client_id, date, status, address) (
    SELECT id, client_id, date, status, address
    FROM orders
    WHERE date < '2020-01-01'
);
-- тоже самое но сокращенный вид
INSERT INTO old_orders SELECT * FROM orders WHERE date < '2020-01-01';

