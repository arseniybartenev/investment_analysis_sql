-- =============================================================================
-- Запрос: Составьте сводную таблицу и выведите среднюю сумму инвестиций для стран,
--         в которых есть стартапы, зарегистрированные в 2011, 2012 и 2013 годах.
--         Данные за каждый год должны быть в отдельном поле.
--         Отсортируйте таблицу по среднему значению инвестиций за 2011 год от большего к меньшему.
-- Таблицы: company
-- =============================================================================

WITH year_2011 AS ( 
    SELECT country_code AS country, 
           AVG(funding_total) AS avg_2011 
    FROM company 
    WHERE EXTRACT(YEAR FROM CAST(founded_at AS date)) = 2011 
    GROUP BY country_code),
    year_2012 AS ( 
    SELECT country_code AS country, 
           AVG(funding_total) AS avg_2012 
    FROM company 
    WHERE EXTRACT(YEAR FROM CAST(founded_at AS date)) = 2012 
    GROUP BY country_code),
    year_2013 AS ( 
    SELECT country_code AS country, 
           AVG(funding_total) AS avg_2013 
    FROM company 
    WHERE EXTRACT(YEAR FROM CAST(founded_at AS date)) = 2013 
    GROUP BY country_code)
SELECT year_2011.country, 
       year_2011.avg_2011, 
       year_2012.avg_2012, 
       year_2013.avg_2013 
FROM year_2011 
INNER JOIN year_2012 ON year_2011.country = year_2012.country 
INNER JOIN year_2013 ON year_2011.country = year_2013.country 
ORDER BY year_2011.avg_2011 DESC;