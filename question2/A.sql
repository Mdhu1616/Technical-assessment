-- ============================================================
-- Question 2 - Rfam SQL Queries
-- ============================================================

-- ------------------------------------------------------------
-- 2A. Write an SQL query to determine how many types of Acacia plants are present in the taxonomy table.

-- Return the result as a clearly named column.

-- ------------------------------------------------------------
SELECT COUNT(DISTINCT species) AS acacia_plant_types
FROM taxonomy
WHERE species LIKE 'Acacia %';