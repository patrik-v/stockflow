CREATE TABLE warehouses (
  id    NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  code  VARCHAR2(10)  NOT NULL CONSTRAINT uq_warehouses_code UNIQUE,
  name  VARCHAR2(100) NOT NULL,
  city  VARCHAR2(100)
);

CREATE TABLE products (
  id          NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  sku         VARCHAR2(30)  NOT NULL CONSTRAINT uq_products_sku UNIQUE,
  name        VARCHAR2(200) NOT NULL,
  unit_price  NUMBER(12,2)  NOT NULL CONSTRAINT ck_products_price CHECK (unit_price >= 0),
  min_stock   NUMBER(10)    DEFAULT 0 NOT NULL,
  is_active   NUMBER(1)     DEFAULT 1 NOT NULL CONSTRAINT ck_products_active CHECK (is_active IN (0, 1)),
  created_at  TIMESTAMP     DEFAULT SYSTIMESTAMP NOT NULL
);