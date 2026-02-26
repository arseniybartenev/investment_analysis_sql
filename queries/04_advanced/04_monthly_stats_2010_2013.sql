-- =============================================================================
-- Запрос: Отберите данные по месяцам с 2010 по 2013 год, когда проходили
--         инвестиционные раунды. Сгруппируйте данные по номеру месяца и получите таблицу:
--         - номер месяца;
--         - количество уникальных названий фондов из США, инвестировавших в этом месяце;
--         - количество компаний, купленных за этот месяц;
--         - общая сумма сделок по покупкам в этом месяце.
-- Таблицы: funding_round, investment, fund, acquisition
-- =============================================================================

WITH fund AS 
    (SELECT EXTRACT(MONTH FROM CAST(fr.funded_at AS date)) AS month, 
            COUNT(DISTINCT(f.name)) AS funds 
     FROM funding_round AS fr 
     INNER JOIN investment AS i ON fr.id = i.funding_round_id 
     INNER JOIN fund AS f ON i.fund_id = f.id 
     WHERE f.country_code = 'USA' 
       AND EXTRACT(YEAR FROM CAST(fr.funded_at AS date)) 
           BETWEEN 2010 AND 2013 
     GROUP BY month), 
     acquisition_tmp AS 
    (SELECT EXTRACT(MONTH FROM CAST(acq.acquired_at AS date)) AS month, 
            COUNT(acq.acquired_company_id) AS count, 
            SUM(acq.price_amount) AS sum 
     FROM acquisition AS acq 
     WHERE EXTRACT(YEAR FROM CAST(acq.acquired_at AS date)) 
           BETWEEN 2010 AND 2013 
     GROUP BY month) 
SELECT ac.month, 
       ac.funds, 
       acquis.count, 
       acquis.sum 
FROM acquisition_tmp AS acquis 
JOIN fund AS ac ON acquis.month = ac.month;