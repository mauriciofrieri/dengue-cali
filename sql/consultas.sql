-- 1. Total de casos
SELECT count (*) FROM casos;

-- 2. Casos por semana
SELECT strftime('%W', fecha_iso) AS semana,
       COUNT(*) AS casos
FROM casos
WHERE strftime('%Y', fecha_iso) = '2023'
GROUP BY semana
ORDER BY semana;

-- 3. Top 10 comunas
SELECT comuna, count (*) AS casos
FROM casos 
GROUP BY comuna
ORDER BY casos DESC;

-- 4. Casos por sexo
SELECT sexo, count (*) AS casos
	FROM casos
GROUP by sexo;

-- 5. Casos por grupo de edad
SELECT
  CASE
    WHEN CAST(edad AS INTEGER) < 5  THEN '0-4'
    WHEN CAST(edad AS INTEGER) < 15 THEN '5-14'
    WHEN CAST(edad AS INTEGER) < 30 THEN '15-29'
    WHEN CAST(edad AS INTEGER) < 60 THEN '30-59'
    ELSE '60+'
  END AS grupo_edad,
  COUNT(*) AS casos
FROM casos
GROUP BY grupo_edad
ORDER BY MIN(CAST(edad AS INTEGER));