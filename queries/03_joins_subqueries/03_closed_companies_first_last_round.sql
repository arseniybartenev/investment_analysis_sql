-- =============================================================================
-- Запрос: Составьте список с уникальными названиями закрытых компаний,
--         для которых первый раунд финансирования оказался последним.
-- Таблицы: company, funding_round
-- =============================================================================

SELECT DISTINCT c.name
FROM company AS c 
LEFT JOIN funding_round AS fr ON c.id = fr.company_id
WHERE fr.is_first_round = 1
    AND fr.is_last_round = 1
    AND c.status = 'closed';