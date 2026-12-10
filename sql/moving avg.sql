WITH t as (
SELECT strftime('%W', fecha_iso) AS semana,
       COUNT(*) AS casos
FROM casos
WHERE strftime('%Y', fecha_iso) = '2023'
GROUP BY semana
)
SELECT semana, casos, 
	AVG(casos) 
	OVER (ORDER BY semana ROWS BETWEEN 3 PRECEDING AND CURRENT ROW)
from t
ORDER BY semana;
