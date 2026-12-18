USE canteen_db;

-- Task 2: Set stock values and show item status
UPDATE menu_items SET stock = 0 WHERE item_id = 1;
UPDATE menu_items SET stock = 10 WHERE item_id = 2;
UPDATE menu_items SET stock = 50 WHERE item_id = 3;

DELIMITER $$

CREATE PROCEDURE show_item_status(IN p_item_id INT)
BEGIN
    DECLARE v_stock INT;

    SELECT stock INTO v_stock
    FROM menu_items
    WHERE item_id = p_item_id;

    IF v_stock = 0 THEN
        SELECT 'Out of stock' AS item_status;
    ELSEIF v_stock < 20 THEN
        SELECT 'Low stock' AS item_status;
    ELSE
        SELECT 'In stock' AS item_status;
    END IF;
END $$

DELIMITER ;

CALL show_item_status(1);
CALL show_item_status(2);
CALL show_item_status(3);


-- Task 3: Restock each item using a WHILE loop
DELIMITER $$

CREATE PROCEDURE restock_all(IN p_amount INT)
BEGIN
    DECLARE v_counter INT DEFAULT 1;

    WHILE v_counter <= 6 DO
        UPDATE menu_items
        SET stock = stock + p_amount
        WHERE item_id = v_counter;

        SET v_counter = v_counter + 1;
    END WHILE;
END $$

DELIMITER ;

CALL restock_all(25);

SELECT * FROM menu_items;


-- Task 4: Calculate inventory value using a cursor
DELIMITER $$

CREATE PROCEDURE inventory_value(OUT p_total DECIMAL(10,2))
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_stock INT;

    DECLARE item_cursor CURSOR FOR
        SELECT price, stock FROM menu_items;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    SET p_total = 0;

    OPEN item_cursor;

    read_loop: LOOP
        FETCH item_cursor INTO v_price, v_stock;

        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;

        SET p_total = p_total + (v_price * v_stock);
    END LOOP;

    CLOSE item_cursor;
END $$

DELIMITER ;

CALL inventory_value(@total);

SELECT @total AS inventory_total;

SELECT SUM(price * stock) AS calculated_total
FROM menu_items;
