SET search_path TO service_center, public;

-- A03: Несуществующий внешний ключ (устройство для несуществующего клиента)
INSERT INTO devices (client_id, kind, model, serial_no) 
VALUES (9999, 'Ноутбук', 'Тест', 'SN-ERR-01');

-- A04: Нарушение CHECK (неверный статус заказа)
UPDATE orders SET status = 'в процессе' WHERE order_id = 1;

-- A04: Нарушение CHECK (завершенный заказ без даты завершения)
UPDATE orders SET status = 'завершён', completed_date = NULL WHERE order_id = 1;

-- A04: Нарушение UNIQUE (дубликат телефона клиента)
INSERT INTO clients (full_name, phone) 
VALUES ('Дубликат', '+79001110001');

-- A04: Нарушение CHECK (отрицательная цена услуги)
INSERT INTO services (name, price) VALUES ('Отрицательная', -100.00);
