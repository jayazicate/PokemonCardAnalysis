
-- Calculate Days Since Release
SELECT 
    card_id,
    date,
    DATEDIFF(day, release_date, date) AS days_since_release,
    market_price,
    sales_volume
FROM pokemon_chase_card_prices;

-- Identify Price Floor Per Card
SELECT 
    card_id,
    MIN(market_price) AS price_floor
FROM pokemon_chase_card_prices
GROUP BY card_id;
