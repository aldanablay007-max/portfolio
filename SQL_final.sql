#Задание1
SELECT 
t.ID_client,
SUM(t.Sum_payment) / COUNT(DISTINCT t.Id_check) AS avg_check_total,
SUM(t.Sum_payment) / 12 AS avg_monthly_spend,
COUNT(DISTINCT t.Id_check) AS total_operations
FROM transactions t
WHERE t.date_new >= '2015-06-01' AND t.date_new < '2016-06-01'
GROUP BY t.ID_client
HAVING COUNT(DISTINCT DATE_FORMAT(t.date_new, '%Y-%m')) = 12;

#Задание2
SELECT 
DATE_FORMAT(t.date_new, '%Y-%m') AS month_year,
SUM(t.Sum_payment) / COUNT(DISTINCT t.Id_check) AS avg_check,
COUNT(DISTINCT t.Id_check) / COUNT(DISTINCT t.ID_client) AS avg_ops_per_client,
COUNT(DISTINCT t.ID_client) AS active_clients,
COUNT(DISTINCT t.Id_check) / SUM(COUNT(DISTINCT t.Id_check)) OVER() * 100 AS share_ops_pct,
SUM(t.Sum_payment) / SUM(SUM(t.Sum_payment)) OVER() * 100 AS share_sum_pct,
SUM(CASE WHEN c.Gender = 'M' THEN t.Sum_payment ELSE 0 END) / SUM(t.Sum_payment) * 100 AS male_spend_pct,
SUM(CASE WHEN c.Gender = 'F' THEN t.Sum_payment ELSE 0 END) / SUM(t.Sum_payment) * 100 AS female_spend_pct,
SUM(CASE WHEN c.Gender IS NULL OR c.Gender = '' THEN t.Sum_payment ELSE 0 END) / SUM(t.Sum_payment) * 100 AS na_spend_pct
FROM transactions t
LEFT JOIN customers c ON t.ID_client = c.Id_client
WHERE t.date_new >= '2015-06-01' AND t.date_new < '2016-06-01'
GROUP BY DATE_FORMAT(t.date_new, '%Y-%m');

#Задание3
SELECT 
CASE 
WHEN c.AGE IS NULL THEN 'NA'
ELSE CONCAT(FLOOR(c.AGE / 10) * 10, '-', FLOOR(c.AGE / 10) * 10 + 9)
END AS age_group,
YEAR(t.date_new) AS year_num,
QUARTER(t.date_new) AS quarter_num,
SUM(t.Sum_payment) AS total_sum,
COUNT(DISTINCT t.Id_check) AS total_ops,
SUM(t.Sum_payment) / COUNT(DISTINCT t.ID_client) AS avg_sum_per_client,
COUNT(DISTINCT t.Id_check) / COUNT(DISTINCT t.ID_client) AS avg_ops_per_client,
SUM(t.Sum_payment) / SUM(SUM(t.Sum_payment)) OVER(PARTITION BY YEAR(t.date_new), QUARTER(t.date_new)) * 100 AS share_of_quarter_sum_pct
FROM transactions t
LEFT JOIN customers c ON t.ID_client = c.Id_client
WHERE t.date_new >= '2015-06-01' AND t.date_new < '2016-06-01'
GROUP BY age_group, year_num, quarter_num
ORDER BY year_num, quarter_num, age_group;