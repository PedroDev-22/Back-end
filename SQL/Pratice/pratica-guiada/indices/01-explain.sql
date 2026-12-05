CREATE TABLE orders (
  order_id bigint GENERATED ALWAYS AS IDENTITY,
  costumer_id bigint,
  CONSTRAINT orders_id_key PRIMARY KEY (order_id)
);

ALTER TABLE orders
RENAME COLUMN costumer_id TO customer_id;

INSERT INTO
  orders (costumer_id)
VALUES
  (generate_series (1, 10000));

SELECT
  *
FROM
  orders;

EXPLAIN ANALYZE
SELECT
  *
FROM
  orders
WHERE
  customer_id = 5000;

-- Execution time: 0.326 ms | Planning time: 0.284 ms
CREATE INDEX idx_orders_customer ON orders (customer_id);

EXPLAIN ANALYZE
SELECT
  *
FROM
  orders
WHERE
  customer_id = 5000;

-- Execution time: 0.088 ms | Planning time: 0.261 ms
