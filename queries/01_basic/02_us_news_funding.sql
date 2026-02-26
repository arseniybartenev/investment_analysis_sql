-- =============================================================================
-- Запрос: Отобразите количество привлечённых средств для новостных компаний США.
-- Таблицы: company
-- Условия: country_code = 'USA', category_code = 'news'
-- Сортировка: по убыванию funding_total
-- =============================================================================

SELECT funding_total
FROM company
WHERE country_code = 'USA'
  AND category_code = 'news'
ORDER BY funding_total DESC;