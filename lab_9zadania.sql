

-- zadanie 1

-- SELECT
--     FIRST_NAME,
--     LAST_NAME,
--     pensja,
--     RANK() OVER (ORDER BY pensja DESC) AS ranking
-- FROM EMPLOYEE;


-- zadanie 2

-- SELECT
--     FIRST_NAME,
--     LAST_NAME,
--     pensja,
--     RANK() OVER (ORDER BY pensja DESC) AS ranking,
--     SUM(pensja) OVER () AS suma_pensji
-- FROM EMPLOYEE;


-- zadanie 3

-- SELECT
--     e.LAST_NAME AS nazwisko,
--     p.PRODUCT_NAME AS nazwa_produktu,
--     SUM(op.SELL_PRICE * op.AMOUNT) OVER (
--         PARTITION BY o.EMPLOYEE_ID
--     ) AS suma_sprzedazy_pracownika,
--     RANK() OVER (
--         ORDER BY (op.SELL_PRICE * op.AMOUNT) DESC
--     ) AS ranking_sprzedazy
-- FROM EMPLOYEE e
-- JOIN `ORDER` o
--     ON e.EMPLOYEE_NAME = o.EMPLOYEE_ID
-- JOIN ORDER_POSITION op
--     ON o.ORDER_ID = op.ORDER_ID
-- JOIN PRODUCT p
--     ON op.PRODUCT_ID = p.PRODUCT_ID;
    

-- zadanie 4

-- SELECT
--     e.LAST_NAME AS nazwisko,
--     p.PRODUCT_NAME AS nazwa_produktu,
--     op.SELL_PRICE AS cena_produktu,
--     COUNT(*) OVER (
--         PARTITION BY op.PRODUCT_ID, o.ORDER_DATE
--     ) AS liczba_transakcji,
--     SUM(op.SELL_PRICE * op.AMOUNT) OVER (
--         PARTITION BY op.PRODUCT_ID, o.ORDER_DATE
--     ) AS suma_zaplacona_dnia,
--     LAG(op.SELL_PRICE) OVER (
--         PARTITION BY op.PRODUCT_ID
--         ORDER BY o.ORDER_DATE, op.POSITION_ID
--     ) AS poprzednia_cena,
--     LEAD(op.SELL_PRICE) OVER (
--         PARTITION BY op.PRODUCT_ID
--         ORDER BY o.ORDER_DATE, op.POSITION_ID
--     ) AS nastepna_cena
-- FROM ORDER_POSITION op
-- JOIN `ORDER` o
--     ON op.ORDER_ID = o.ORDER_ID
-- JOIN EMPLOYEE e
--     ON o.EMPLOYEE_ID = e.EMPLOYEE_NAME
-- JOIN PRODUCT p
--     ON op.PRODUCT_ID = p.PRODUCT_ID;


-- zadanie 5

-- SELECT
--     p.PRODUCT_NAME AS nazwa_produktu,
--     op.SELL_PRICE AS cena,
--     SUM(op.SELL_PRICE * op.AMOUNT) OVER (
--         PARTITION BY MONTH(o.ORDER_DATE)
--     ) AS suma_calkowita_miesiaca,
--     SUM(op.SELL_PRICE * op.AMOUNT) OVER (
--         PARTITION BY MONTH(o.ORDER_DATE)
--         ORDER BY o.ORDER_DATE, op.POSITION_ID
--     ) AS suma_rosnaca_miesiaca
-- FROM ORDER_POSITION op
-- JOIN `ORDER` o
--     ON op.ORDER_ID = o.ORDER_ID
-- JOIN PRODUCT p
--     ON op.PRODUCT_ID = p.PRODUCT_ID; 

-- zadanie 6

-- SELECT
--     c.CATEGORY_NAME AS nazwa_kategorii,
--     SUM(CASE
--         WHEN MONTH(o.ORDER_DATE) = 1
--         THEN op.SELL_PRICE * op.AMOUNT
--         ELSE 0
--     END) AS suma_styczen,
--     SUM(CASE
--         WHEN MONTH(o.ORDER_DATE) = 2
--         THEN op.SELL_PRICE * op.AMOUNT
--         ELSE 0
--     END) AS suma_luty,
--     SUM(CASE
--         WHEN MONTH(o.ORDER_DATE) = 3
--         THEN op.SELL_PRICE * op.AMOUNT
--         ELSE 0
--     END) AS suma_marzec,
--     SUM(CASE
--         WHEN MONTH(o.ORDER_DATE) = 4
--         THEN op.SELL_PRICE * op.AMOUNT
--         ELSE 0
--     END) AS suma_kwiecien,
--     ABS(
--         SUM(CASE
--             WHEN MONTH(o.ORDER_DATE) = 4
--             THEN op.SELL_PRICE * op.AMOUNT
--             ELSE 0
--         END)
--         -
--         SUM(CASE
--             WHEN MONTH(o.ORDER_DATE) = 1
--             THEN op.SELL_PRICE * op.AMOUNT
--             ELSE 0
--         END)
--     ) AS roznica_kwiecien_styczen
-- FROM CATEGORY c
-- JOIN PRODUCT p
--     ON c.CATEGORY_ID = p.CATEGORY_ID
-- JOIN ORDER_POSITION op
--     ON p.PRODUCT_ID = op.PRODUCT_ID
-- JOIN `ORDER` o
--     ON op.ORDER_ID = o.ORDER_ID
-- WHERE o.ORDER_DATE >= '2025-01-01'
--   AND o.ORDER_DATE < '2025-05-01'
-- GROUP BY c.CATEGORY_ID, c.CATEGORY_NAME
-- ORDER BY c.CATEGORY_NAME;


-- zadanie 7

-- SELECT
--     c.CATEGORY_NAME AS nazwa_kategorii,
--     p.PRODUCT_NAME AS nazwa_produktu,
--     p.PURCHASE_PRICE AS cena,
--     MIN(p.PURCHASE_PRICE) OVER (
--         PARTITION BY p.CATEGORY_ID
--     ) AS minimalna_cena,
--     MAX(p.PURCHASE_PRICE) OVER (
--         PARTITION BY p.CATEGORY_ID
--     ) AS maksymalna_cena,
--     MAX(p.PURCHASE_PRICE) OVER (
--         PARTITION BY p.CATEGORY_ID
--     ) -
--     MIN(p.PURCHASE_PRICE) OVER (
--         PARTITION BY p.CATEGORY_ID
--     ) AS roznica_cen
-- FROM PRODUCT p
-- JOIN CATEGORY c
--     ON p.CATEGORY_ID = c.CATEGORY_ID;


-- zadanie 8

-- SELECT
-- 	p.PRODUCT_NAME AS nazwa_produktu,
--     o.ORDER_DATE AS data_zamowienia,
--     op.SELL_PRICE AS cena,
--     AVG(op.SELL_PRICE) OVER (
--     PARTITION BY p.PRODUCT_ID
--     ORDER BY o.ORDER_DATE, op.POSITION_ID
--     ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
--     ) AS srednia_kroczaca
--     from ORDER_POSITION op
--     JOIN `ORDER` o 
-- 		ON op.ORDER_ID = o.ORDER_ID
-- 	JOIN PRODUCT p 
-- 		ON op.PRODUCT_ID = p.PRODUCT_ID


-- zadanie 9

-- SELECT
--     p.PRODUCT_NAME AS nazwa_produktu,
--     c.CATEGORY_NAME AS kategoria,
--     p.PURCHASE_PRICE AS cena,
--     RANK() OVER (
--         PARTITION BY p.CATEGORY_ID
--         ORDER BY p.PURCHASE_PRICE
--     ) AS ranking_cen,
--     ROW_NUMBER() OVER (
--         PARTITION BY p.CATEGORY_ID
--         ORDER BY p.PURCHASE_PRICE
--     ) AS numer_wiersza,
--     DENSE_RANK() OVER (
--         PARTITION BY p.CATEGORY_ID
--         ORDER BY p.PURCHASE_PRICE
--     ) AS ranking_gesty
-- FROM PRODUCT p
-- JOIN CATEGORY c
--     ON p.CATEGORY_ID = c.CATEGORY_ID;


-- zadanie 10 

-- SELECT
--     e.LAST_NAME AS nazwisko_pracownika,
--     p.PRODUCT_NAME AS nazwa_produktu,
--     op.SELL_PRICE * op.AMOUNT AS wartosc_sprzedazy,
--     SUM(op.SELL_PRICE * op.AMOUNT) OVER (
--         PARTITION BY o.EMPLOYEE_ID
--         ORDER BY o.ORDER_DATE, op.POSITION_ID
--     ) AS skumulowana_wartosc_sprzedazy,
--     RANK() OVER (
--         PARTITION BY o.EMPLOYEE_ID
--         ORDER BY (op.SELL_PRICE * op.AMOUNT) DESC
--     ) AS ranking_sprzedazy
-- FROM ORDER_POSITION op
-- JOIN `ORDER` o
--     ON op.ORDER_ID = o.ORDER_ID
-- JOIN EMPLOYEE e
--     ON o.EMPLOYEE_ID = e.EMPLOYEE_NAME
-- JOIN PRODUCT p
--     ON op.PRODUCT_ID = p.PRODUCT_ID;

-- zadanie 11

-- SELECT DISTINCT
--     e.FIRST_NAME AS imie,
--     e.LAST_NAME AS nazwisko,
--     j.POSITION_NAME AS stanowisko
-- FROM EMPLOYEE e
-- JOIN JOB_POSITION j
--     ON e.JOB_POSITION_ID = j.JOB_POSITION_ID
-- JOIN `ORDER` o
--     ON e.EMPLOYEE_NAME = o.EMPLOYEE_ID;


