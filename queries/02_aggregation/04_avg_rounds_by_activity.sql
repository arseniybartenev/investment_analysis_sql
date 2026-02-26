-- =============================================================================
-- Запрос: Для каждой из категорий, назначенных в предыдущем задании,
--         посчитайте округлённое до ближайшего целого числа среднее количество
--         инвестиционных раундов, в которых фонды принимали участие.
--         Выведите категории и среднее число раундов, отсортировав по возрастанию среднего.
-- Таблицы: fund
-- =============================================================================

WITH category AS (
    SELECT *,
        CASE
            WHEN invested_companies >= 100 THEN 'high_activity'
            WHEN invested_companies >= 20 THEN 'middle_activity'
            ELSE 'low_activity'
        END AS activity
    FROM fund
)
SELECT activity,
       ROUND(AVG(investment_rounds)) AS mean_rounds
FROM category
GROUP BY activity
ORDER BY mean_rounds;