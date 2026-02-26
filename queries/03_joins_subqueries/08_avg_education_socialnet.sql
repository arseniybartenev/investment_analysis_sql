-- =============================================================================
-- Запрос: Напишите похожий запрос: выведите среднее число учебных заведений
--         (всех, не только уникальных), которые окончили сотрудники Socialnet.
-- Таблицы: education, people, company
-- =============================================================================

WITH average_instit AS 
(SELECT people.id, 
        COUNT(ed.instituition) 
FROM education AS ed 
LEFT JOIN people ON ed.person_id = people.id 
WHERE people.company_id IN ( 
       SELECT id 
       FROM company 
       WHERE name = 'Socialnet'
  ) 
  GROUP BY people.id 
) 
SELECT AVG(COUNT) 
FROM average_instit;