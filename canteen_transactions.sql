USE canteen_db;

-- Task 2: Two order lines remain after rolling back the mistaken third line.
-- These inserts also fire trg_reduce_stock. Because the transaction is
-- rolled back to the savepoint, the third insert and its trigger update
-- are rolled back together (assuming InnoDB tables).

START TRANSACTION;

-- First order line
INSERT INTO orders (item_id, quantity, order_date)
VALUES (1, 2, CURDATE());

-- Second order line
INSERT INTO orders (item_id, quantity, order_date)
VALUES (2, 3, CURDATE());

SAVEPOINT order_savepoint;

-- Mistaken third order line
INSERT INTO orders (item_id, quantity, order_date)
VALUES (3, 500, CURDATE());

-- Undo only the mistaken third order line.
ROLLBACK TO SAVEPOINT order_savepoint;

-- Keep the first two order lines.
COMMIT;

-- Show orders at the end.
SELECT * FROM orders;
