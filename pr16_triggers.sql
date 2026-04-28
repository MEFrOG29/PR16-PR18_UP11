DELIMITER $$
CREATE TRIGGER before_delete_customer
BEFORE DELETE
ON market.customers
FOR EACH ROW
BEGIN
	DELETE FROM market.content
    WHERE id_order = (SELECT id_order FROM market.orders WHERE id_customer = OLD.id_customer);
	DELETE FROM market.orders
    WHERE id_customer = OLD.id_customer;
END $$

DELIMITER $$
CREATE TRIGGER before_insert_books
BEFORE INSERT
ON market.books
FOR EACH ROW
BEGIN
	SET NEW.price =
    CASE
		WHEN NEW.price > 5000.00
			THEN 5000.00
		ELSE NEW.price
	END;
END $$

DELIMITER $$
CREATE TRIGGER before_insert_orders
BEFORE INSERT
ON market.orders
FOR EACH ROW
BEGIN
    SET NEW.order_date = CURRENT_TIMESTAMP;
END $$

DELIMITER $$
CREATE TRIGGER before_insert_content
BEFORE INSERT
ON market.content
FOR EACH ROW
BEGIN
	UPDATE market.books
    SET count = count - NEW.count
    WHERE id_book = NEW.id_book;
END $$
