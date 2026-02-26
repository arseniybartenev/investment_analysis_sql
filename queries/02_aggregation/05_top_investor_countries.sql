-- =============================================================================
-- Запрос: Проанализируйте, в каких странах находятся фонды, которые чаще всего инвестируют в стартапы.
--         Для каждой страны посчитайте минимальное, максимальное и среднее число компаний,
--         в которые инвестировали фонды этой страны, основанные с 2010 по 2012 год включительно.
--         Исключите страны с фондами, у которых минимальное число компаний равно нулю.
--         Выгрузите десять самых активных стран-инвесторов: отсортируйте по среднему (убывание),
--         затем по коду страны (лексикографически).
-- Таблицы: fund
-- =============================================================================

WITH tabl AS (
    SELECT  DISTINCT country_code,
            MIN(invested_companies) OVER (overover) AS min_count_fund,
            MAX(invested_companies) OVER (overover) AS max_count_fund,
            AVG(invested_companies) OVER (overover) AS avg_count_fund
    FROM fund
    WHERE EXTRACT(YEAR FROM CAST(founded_at AS date)) BETWEEN 2010 AND 2012
    WINDOW overover AS (PARTITION BY country_code)
)
SELECT *
FROM tabl
WHERE min_count_fund != 0
ORDER BY avg_count_fund DESC, country_code
LIMIT 10;