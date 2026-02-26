-- =============================================================================
-- Запрос: Составьте список уникальных номеров сотрудников,
--         которые работают в компаниях, отобранных в предыдущем задании.
-- Таблицы: company, funding_round, people
-- =============================================================================

SELECT DISTINCT p.id
FROM company AS c 
LEFT JOIN funding_round AS fr ON c.id = fr.company_id
JOIN people AS p ON p.company_id = c.id
WHERE fr.is_first_round = 1
    AND fr.is_last_round = 1
    AND c.status = 'closed';