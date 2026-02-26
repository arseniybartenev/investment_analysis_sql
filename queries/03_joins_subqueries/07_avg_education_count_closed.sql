-- =============================================================================
-- Запрос: Дополните предыдущий запрос и выведите среднее число учебных заведений
--         (всех, не только уникальных), которые окончили сотрудники разных компаний.
--         Нужно вывести только одну запись, группировка здесь не понадобится.
-- Таблицы: company, funding_round, people, education
-- =============================================================================

WITH 
id_people_closed AS (
    SELECT DISTINCT p.id AS id
    FROM company AS c 
    LEFT JOIN funding_round AS fr ON c.id = fr.company_id
    JOIN people AS p ON p.company_id = c.id
    WHERE fr.is_first_round = 1
        AND fr.is_last_round = 1
        AND c.status = 'closed'
),
id_graduated AS (
    SELECT  person_id,
        instituition
    FROM education
    WHERE NOT instituition IS NULL
)
SELECT AVG(COUNT)
FROM (SELECT ipc.id,
        COUNT(ig.instituition)
    FROM id_people_closed AS ipc 
    INNER JOIN id_graduated AS ig ON ipc.id = ig.person_id
    GROUP BY ipc.id);