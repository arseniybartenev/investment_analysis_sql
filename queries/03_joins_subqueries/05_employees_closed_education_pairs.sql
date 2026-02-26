-- =============================================================================
-- Запрос: Составьте таблицу, куда войдут уникальные пары с номерами сотрудников
--         из предыдущей задачи и учебным заведением, которое окончил сотрудник.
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
    SELECT DISTINCT person_id,
        instituition
    FROM education
    WHERE NOT instituition IS NULL ## проверка логичнее была бы по 'graduated_at', 
                                   ## так как факт наличия названия 'instituition' 
                                   ## не является фактом окончания обучения.
                                   ## (Можно продолжать учиться)
)
SELECT ipc.id,
       ig.instituition
FROM id_people_closed AS ipc 
INNER JOIN id_graduated AS ig ON ipc.id = ig.person_id;