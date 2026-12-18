USE canteen_db;

-- Scenario 1: Trigger reduces stock by exactly the ordered quantity.
-- ChatGPT expected: After ordering 3 of item 4, its stock is 3 lower.
-- MySQL actual: Record the stock_before and stock_after values shown by Workbench.

SELECT stock AS stock_before
FROM menu_items
WHERE item_id = 4;

CALL place_order(4, 3);

SELECT stock AS stock_after
FROM menu_items
WHERE item_id = 4;


-- Scenario 2: An order for an unknown item should fail and be rolled back.
-- ChatGPT expected: The procedure prints 'Order failed'; order count is unchanged.
-- MySQL actual: Record the message and both counts shown by Workbench.

SELECT COUNT(*) AS orders_before
FROM orders;

CALL place_order(99, 2);

SELECT COUNT(*) AS orders_after
FROM orders;


-- Scenario 3: ROLLBACK TO SAVEPOINT keeps the first two lines and removes
-- the mistaken third line. Trigger stock changes from the third line
-- should also be rolled back when the tables use InnoDB.
-- ChatGPT expected: Two rows are inserted before the savepoint rollback;
-- the third row is absent after COMMIT.
-- MySQL actual: Record the rows shown by Workbench.

START TRANSACTION;

INSERT INTO orders (item_id, quantity, order_date)
VALUES (1, 1, CURDATE());

INSERT INTO orders (item_id, quantity, order_date)
VALUES (2, 1, CURDATE());

SAVEPOINT scenario_savepoint;

INSERT INTO orders (item_id, quantity, order_date)
VALUES (3, 500, CURDATE());

ROLLBACK TO SAVEPOINT scenario_savepoint;

COMMIT;

SELECT * FROM orders
ORDER BY order_id DESC
LIMIT 5;
