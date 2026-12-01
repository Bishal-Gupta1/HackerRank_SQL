-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 279
-- Score: 1.0

SELECT 
  CASE
      WHEN P IS NULL THEN CONCAT(N, ' Root')
      WHEN N IN (SELECT DISTINCT P FROM BST) THEN CONCAT(N, ' Inner')
      ELSE CONCAT(N, ' Leaf')
  END
FROM BST
ORDER BY N;
