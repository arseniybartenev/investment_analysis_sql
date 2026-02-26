-- =============================================================================
-- Запрос: Выгрузите таблицу, в которой будут такие поля:
--         - название компании-покупателя;
--         - сумма сделки;
--         - название компании, которую купили;
--         - сумма инвестиций, вложенных в купленную компанию;
--         - доля (во сколько раз сумма покупки превысила сумму инвестиций),
--           округлённая до ближайшего целого числа.
--         Не учитывайте сделки с суммой покупки = 0 и с суммой инвестиций = 0.
--         Отсортируйте по сумме сделки (убывание), затем по названию купленной компании.
--         Ограничьте первыми десятью записями.
-- Таблицы: acquisition, company
-- =============================================================================

SELECT acquiring.name AS buyer, 
       acq.price_amount AS transaction_amount, 
       acquired.name AS bought,     
       acquired.funding_total AS amount_investments,     
       ROUND(acq.price_amount / acquired.funding_total) AS ratio 
FROM acquisition AS acq 
LEFT JOIN company AS acquiring ON acquiring.id = acq.acquiring_company_id 
LEFT JOIN company AS acquired ON acquired.id = acq.acquired_company_id 
WHERE acq.price_amount > 0 AND acquired.funding_total > 0 
ORDER BY acq.price_amount DESC, acquired.name 
LIMIT 10;