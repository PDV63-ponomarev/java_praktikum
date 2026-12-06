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
 Используется для обьединения таблиц

 INNER JOIN  - объединяет по "внутренней" области, общей для двух таблиц.
 Показывает таблицу с значениями, связанные поля которых присутствуют в обоих таблицах.
 Если данные присутствуют только в одной таблице, то в финальную не попадут.

 LEFT OUTER JOIN - предплогает, что в результат слияния войдут все записи из левой (первой) таблицы.
 Записи из правой (второй) сохраняются только в случае если значение совпадает со значением из 1 таблицы.

 RIGHT OUTHER JOIN - правое внешнее объединение. Предпологается, что данные из правой (второй) таблицы
 войдут в полном обьеме, а данные из левой только в случае совпадения значений.

 FULL OUTHER JOIN - объединяет все данные из левой и правой таблиц. Если не нашлось совпадений,
 на месте значения будет NUL
  */

 SELECT c.first_name,
        c.last_name,
        i.total
 FROM invoice AS i
 INNER JOIN client AS c ON i.customer_id = c.customer_id
 LIMIT 10;


-- обьединение нескольких таблиц

FROM table1
INNER JOIN table2 ON table1.id = table2.id
INNER JOIN table3 ON table1.id = tavle3.id


/*
составления списка покупателей с самыми крупными заказами.
Фильтр данных по средней сумме заказа
Добавления минимальной и максимальнуй суммы заказа для каждого покупателя
Кол-во заказов
 */

SELECT c.first_name,
       c.last_name,
       MIN(i.total) AS min_cost,
       MAX(i.total) AS max_cost
       ROUND(AVG(i.total), 2) AS average_cost,
       COUNT(i.total) AS total) AS total_purchases
FROM invoice AS i
INNER JOIN client AS c ON i.cutomer_id = c.cutomer_id
WHERE i.county = 'USA'
GROUP BY first_name, last_name
ORDER BY average_cost DESC
LIMIT 10;


-- показать всех артистов и их альбомы
SELECT art.name,
       alb.title
FROM artist AS art
LEFT OUTER JOIN album AS alb ON art.artist_id = alb.artist_id;

-- результат равен с пред таблицей
SELECT art.name,
       alb.title
FROM album AS alb
RIGHT OUTER JOIN artist AS art ON art.artist_id = alb.artist_id;


/*
 Таблица однофамильцев пользователей и актеров.
 Если нет внешних ключей, то связь можно произвести через поля с одинаковыми названиями и похожим содержанием.
 Главное чтобы тип таких значений соответствовал друг другу
 */
SELECT a.actor_id,
       a.first_name,
       a.last_name,
       u.first_name,
       u.last_name
FROM actor AS a
FULL OUTER JOIN user AS u ON a.last_name = u.last_name;
-- для актеров и пользователей без однофамильцев, поля однофамильцев преобразовались в null


/*
 UNION
 обьединение таблиц по вертикали.
 Два правила обьежинения по вертикали:
    - Извлекать поля из одной таблицы нужно в том же порядке, что и из другой.
    Число извлекаемых полей тоже должно совпадать.
    - Типы данных в полях должны соответствовать друг другу.
    Обьединить поля типа integer и real(число с запятой) - можно
 */

SELECT i.billing_country,
       COUNT(i.total) AS total_purchases
FROM invoice AS i
WHERE i.billing_country IN ('USA',
                            'Germany',
                            'Brazil')
  AND EXTRACT(YEAR FROM cast(invoice_date AS date)) = 2009
GROUP BY i.billing_country
UNION -- объединение таблиц
SELECT i.billing_country,
       COUNT(i.total) AS total_purchases
FROM invoice AS i
WHERE i.billing_country IN ('USA',
                            'Germany',
                            'Brazil')
  AND EXTRACT(YEAR FROM cast(invoice_date AS date)) = 2013
GROUP BY i.billing_country;

-- UNION не дублирует данные, если строка в обоих таблицах полностью идентична
-- UNION ALL заносит полностью все значения, в том числе полные дубликаты.

-- обьединение нескольких запросов
запрос1
UNION ALL
запрос2
UNION ALL
запрос3;

/*
Подзапросы в FROM
Можно сначала собрать нужные значения в таблицу, а затем из ее данных получить нужную информацию.

Например нужно отобрать возрастные рейтинги фильмов с самым большим средним значением цены аренды,
затем посчитать среднее от пяти отобранных значений. Нахождение средних значений от средних значений.
Сначала считается средняя цена аренды фильма для каждого рейтинга, затем поместить результат в AVG
*/

SELECT AVG(best_rating.average_rental)
FROM (SELECT m.rating,
             AVG(m.rental_rate) AS average_rental
      FROM movie AS m
      GROUP BY m.rating
      ORDER BY average_rental DESC
          LIMIT 5) AS best_rating;

/*
 Подзапросы в WHERE
 Когда нужно собрать всю информацию о пользователях, которые оформили самые крупные заказы.
 СНачала надо найти таких пользователей.
Затем вывести о них информацию
 */
SELECT  *
FROM client
WHERE customer_id IN (SELECT customer_ID
                      FROM invoice
                      GROUP BY customer_ID
                      ORDER BY SUM(total) DESC
                      LIMIT10 );
