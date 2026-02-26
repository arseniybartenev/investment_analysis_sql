-- =============================================================================
-- Запрос: Для каждой компании найдите количество учебных заведений,
--         которые окончили её сотрудники. Выведите название компании
--         и число уникальных названий учебных заведений.
--         Составьте топ-5 компаний по количеству университетов.
-- Таблицы: company, people, education
-- =============================================================================

SELECT  c.name AS company,
        COUNT(DISTINCT e.instituition) AS count_inst
FROM company AS c 
LEFT JOIN people AS p ON c.id = p.company_id
LEFT JOIN education AS e ON p.id = e.person_id
GROUP BY company
ORDER BY count_inst DESC
LIMIT 5;