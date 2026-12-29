 -- QUERY 1: All Expenses in October Ordered by Date (DESC)
    SELECT * FROM expenses WHERE date >= '2026-10-01' AND date < '2026-11-01' ORDER BY DATE DESC;

    -- QUERY 2: Total spent per category (JOIN and GROUP BY)
    SELECT * FROM categories JOIN expenses ON categories.id = expenses.category_id; -- I couldn't proceed so I searched for a solution

    -- Solution
    SELECT 
        c.name AS category_name,
        COUNT(e.id) AS total_transaction,
        SUM(e.amount) AS total_spent
    FROM expenses e
    INNER JOIN categories c
        ON e.category_id = c.id
    GROUP BY c.name
    ORDER BY total_spent DESC;

-- QUERY 3: 5 largest expenses with their category names
SELECT c.name AS category, e.note, e.amount, e.date
FROM expenses e
JOIN categories c ON c.id = e.category_id
ORDER BY e.amount DESC
LIMIT 5;

-- QUERY 4: The average expense amount per category
SELECT 
    c.name AS categoryName,
    COUNT(e.id) AS total_transaction,
    ROUND(AVG(e.amount), 2) AS avg_amount_spent
FROM expenses e 
INNER JOIN categories c 
    ON e.category_id = c.id
GROUP BY c.name 
ORDER BY avg_amount_spent DESC;

-- QUERY 5: Days with more than 2 expenses;
SELECT date, COUNT(*) FROM expenses GROUP BY date HAVING COUNT(*) > 2;

SELECT
    date,
    COUNT(*) AS no_of_expenses
FROM expenses 
GROUP BY date
HAVING COUNT(*) > 2
ORDER BY no_of_expenses DESC;

-- QUERY 6: Categories that has no expense at all Using left join
SELECT 
    c.id,
    c.name AS unused_category
FROM categories c
LEFT JOIN expenses e
ON e.category_id = c.id
WHERE e.id IS NULL;


-- QUERY 7: total spending per month 
-- Don't know how to do this so I used a search help
SELECT 
    DATE_TRUNC('month', date)::DATE AS month, 
    COUNT(*) AS total_transaction,
    SUM(amount) AS monthly_total
FROM expenses 
GROUP BY DATE_TRUNC('month', date)
ORDER BY month DESC;

-- QUERY 8: Category whose total is above a given amount.
SELECT
    c.name AS category,
    COUNT(e.id) AS total_transaction,
    SUM(e.amount) AS total_amount
FROM categories c
INNER JOIN expenses e
ON e.category_id = c.id 
GROUP BY c.name
HAVING SUM(e.amount) > 10000;

-- QUERY 9: The single most expensive expense in each category
SELECT DISTINCT ON (c.name)
    c.name AS category, e.amount, e.date, e.note 
FROM expenses e
JOIN categories c ON c.id = e.category_id 
ORDER BY c.name, e.amount DESC;

-- QUERY 10: Run EXPLAIN ANALYZE on a date range query
-- Don't know how to run this so I proceed to using full search help but still could't understand

-- 1. Add test data (about 200,000 rows)
INSERT INTO expenses (category_id, amount, date, note)
SELECT
    (SELECT id FROM categories WHERE name = 'Food'),
    (random() * 10000 + 100)::NUMERIC(12,2),
    DATE '2024-01-01' + (random() * 1000)::INT,
    'bulk test row'
FROM generate_series(1, 200000);

-- 2. Remove the index and measure
DROP INDEX IF EXISTS idx_expenses_date;
ANALYZE expenses;
EXPLAIN ANALYZE
SELECT * FROM expenses WHERE date >= '2026-10-01' AND date < '2026-11-01';

-- 3. Add the index back and measure again
CREATE INDEX idx_expenses_date ON expenses (date DESC);
ANALYZE expenses;
EXPLAIN ANALYZE
SELECT * FROM expenses WHERE date >= '2026-10-01' AND date < '2026-11-01';

-- 4. Clean up
DELETE FROM expenses WHERE note = 'bulk test row';