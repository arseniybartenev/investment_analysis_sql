-- =============================================================================
-- Запрос: Выгрузите таблицу, в которую войдут названия компаний из категории social,
--         получившие финансирование с 2010 по 2013 год включительно.
--         Проверьте, что сумма инвестиций не равна нулю. Выведите также номер месяца,
--         в котором проходил раунд финансирования.
-- Таблицы: company, funding_round
-- =============================================================================

SELECT company.name, 
       EXTRACT(MONTH FROM CAST(funding_round.funded_at AS date)) 
FROM company 
LEFT JOIN funding_round ON company.id = funding_round.company_id 
WHERE company.category_code = 'social' 
  AND EXTRACT(YEAR FROM CAST(funding_round.funded_at AS date)) BETWEEN 2010 AND 2013 
  AND funding_round.raised_amount > 0;