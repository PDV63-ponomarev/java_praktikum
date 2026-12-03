SELECT поле1,
       поле2,
       поле3
FROM таблица;


SELECT что FROM откуда;


SELECT * FROM бд;


-- однострочный коментарий

/*
 многострочный коментарий
 */

SELECT поле1,
       поле2
FROM таблица
LIMIT 10; -- показать первые 10 записей

= -- равно
<> и != -- не равно
> -- больше
< -- меньше
>= -- больше или равно
<= -- меньше или равно

SELECT id,
       name
FROM table
WHERE id = 5; -- показать строки где id равен 5

WHERE string = 'text'
WHERE date = '2026-12-03' -- 3 декабря 2026

AND -- и
OR -- или
NOT -- не

WHERE city = 'Тольятти'
AND age < 55;

WHERE city = 'Тольятти'
OR city = 'Москва';

WHERE NOT city = 'Самара'
OR NOT city = 'Тверь';

SELECT *
FROM price
WHERE summ > 100;
AND county = 'Russia'
AND NOT city = 'Moscow'
OR id = 13;
/*
Показать все записи чья сумма больше 100 и из россии, но не из москвы.
А так же запись с ИД 13
 */

-- AND имеет больший приоретите чем OR
WHERE age > 18
AND city = 'Омск'
OR city = 'Пермь'
AND age < 18;

WHERE (age > 18
AND city = 'Омск')
OR (city = 'Пермь'
AND age < 18);
-- результат будет равен

-- null показывает что значение поля отсутствует
SELECT email,
       name
FROM table
WHERE email IS NULL
OR name IS NOT NULL;
-- выведет строки где email пустой или name не пустое