SET search_path TO service_center, public;

SELECT count(*) FROM orders;

INSERT INTO orders (device_id, employee_id, accepted_date, status) 
VALUES (1, 2, current_date, 'принят');

DELETE FROM orders WHERE order_id = 1;
UPDATE services SET price = 0 WHERE service_id = 1;
CREATE TABLE hack (id int);
SELECT * FROM orders;
INSERT INTO orders (device_id, employee_id) VALUES (1, 1);
DELETE FROM order_items;
