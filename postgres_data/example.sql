-- Creación de tabla users
CREATE TABLE IF NOT EXISTS users (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    password    VARCHAR(100) NOT NULL,
    --tiempo de creacion
    created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Creación de tabla products
CREATE TABLE IF NOT EXISTS products (
    id          SERIAL PRIMARY KEY,
    user_id     INT NOT NULL,
    name        VARCHAR(100) NOT NULL,
    price       NUMERIC(10,2) NOT NULL,
    description VARCHAR(255) NOT NULL,

    -- Validaciones
    CONSTRAINT products_name_chk  CHECK (length(btrim(name)) > 0),
    CONSTRAINT products_price_chk CHECK (price > 0),

    -- Clave foránea (mismo tipo que users.id)
    CONSTRAINT products_user_fk
      FOREIGN KEY (user_id) REFERENCES users(id)
      ON DELETE CASCADE
);

-- Creación de índice para la tabla products 
CREATE INDEX IF NOT EXISTS idx_products_user_id ON products(user_id);