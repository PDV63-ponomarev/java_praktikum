/*
 Первичный ключ уникальный, тоже может использоваться для связи таблиц
 внешний ключ в основном отвечает за связи между таблицами и может повторяться

 Виды связей таблиц
 1) Один к одному. Примеры:
    - Таблица с адресами email пользователей и таблица с номерами учетных записей
    - Таблица абитуриентов и таблица действуюзих внутренних паспортов
 2) Один к многим. Примеры:
    - Таблица с производителями машин и таблица с моделями автомобилей
    - Таблица учеников и таблица с датами их рождения
 3) Многие к многим. Примеры:
    - Таблица супов и таблица ингридиентов
    - Таблица с магазинами и таблица с поставшиками
 */

 /*
 CAST приводит значение к заданному типу.
 CAST(invoice_date AS date) - конвертирует значение поля invoice_date к типу date

 EXTRACT позволяет извлечь часть даты.
 EXTRACT(YEAR FROM CAST(invoice_date AS date) - извлекает год
  */
SELECT EXTRACT(YEAR FROM CAST(invoice_date AS date)),
       MIN(total),
       MAX(total),
       SUM(total),
       COUNT(total),
       ROUND(SUM(total)/COUNT(DISTINCT(customer_id)))
FROM invoice
WHERE billing_country IN ('USA', 'United Kingdom', 'Germany')
GROUP BY EXTRACT(YEAR FROM CAST(invoice_date AS date))
ORDER BY EXTRACT(YEAR FROM CAST(invoice_date AS date)) DESC;

/*
 Псевдонимы - временное название, присваиваемое в запросе таблицы или поле.
 Иногда называются алиасами.
 В исходной базе название таблицы или поля не меняется.
 Для назначения псевдонима используется оператор AS после оператора SELECT.
 Можно сократить и без AS
 */
SELECT EXTRACT(YEAR FROM CAST(invoice_date AS DATE)) AS year_of_purchase
SELECT EXTRACT(YEAR FROM CAST(invoice_date AS DATE)) year_of_purchase
...
GROUP BY year_of_purchase
ORDER BY year_of_purchase DESC;

/*
 Так же можно и для назначения таблицам
 */
 ...
 FROM table AS t
 ...
 FROM table t
 ...

 /*
 Можно дополнительно указать в какой таблице находится нужное поле.
 Сначала указывается псевдоним таблицы, а через точку название поля
  */
 ...
 MIN(t.price)
 ...

 SELECT EXTRACT(YEAR FROM CAST(i.invoice_date AS DATE)) AS year_of_purchase,
       MIN(i.total) AS min_cost,
       MAX(i.total) AS max_cost,
       SUM(i.total) AS total_revenue,
       COUNT(i.total) AS total_purchases,
       ROUND(SUM(i.total)/COUNT(DISTINCT(i.customer_id))) AS average_receipt
FROM invoice AS i
WHERE billing_country IN ('USA', 'United Kingdom', 'Germany')
GROUP BY year_of_purchase
ORDER BY year_of_purchase DESC;

 /*
 К псевдонимам нельзя обращаться в WHERE или HAVING. Сначала данные отбираются по условиям,
 и только потом поля назначаются псевдонимы
  */

 /*
 JOIN
  */