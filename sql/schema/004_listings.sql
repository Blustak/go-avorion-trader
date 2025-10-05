-- +goose Up
CREATE TABLE listings(
    id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    good_id INTEGER NOT NULL REFERENCES trade_goods(id),
    market_id INTEGER NOT NULL REFERENCES markets(id),
    price_per_unit INTEGER NOT NULL CHECK (price_per_unit > 0),
    amount INTEGER NOT NULL CHECK (amount > 0),
    order_type TEXT NOT NULL CHECK (order_type IN ('buy', 'sell'))
);
CREATE VIEW buy_orders AS SELECT * FROM listings WHERE order_type = 'buy';
CREATE VIEW sell_orders AS SELECT * FROM listings WHERE order_type = 'sell';
-- +goose Down
DROP VIEW sell_orders;
DROP VIEW buy_orders;
DROP TABLE listings;
