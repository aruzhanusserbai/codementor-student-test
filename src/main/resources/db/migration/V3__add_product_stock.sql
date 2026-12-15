ALTER TABLE products ADD COLUMN stock INT NOT NULL DEFAULT 0;

-- High enough that ordinary order-creation tests never run it out; the
-- concurrency test for ticket 16 drains one product down to a small number
-- itself before testing the oversell scenario.
UPDATE products SET stock = 2000;
