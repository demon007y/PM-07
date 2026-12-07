SELECT 'members' AS tbl, COUNT(*), SUM(id), SUM(amount) FROM members
UNION ALL
SELECT 'subscriptions', COUNT(*), SUM(id), SUM(amount) FROM subscriptions
UNION ALL
SELECT 'visits', COUNT(*), SUM(id), SUM(amount) FROM visits;

SELECT * FROM members WHERE id=1;
SELECT * FROM subscriptions WHERE id=1;
SELECT * FROM visits WHERE id=1;
