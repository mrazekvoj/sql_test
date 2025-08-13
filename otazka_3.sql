ALTER TABLE public.products
ADD CONSTRAINT pk_products_name
PRIMARY KEY (product_name);

ALTER TABLE public.transactions 
ADD CONSTRAINT fk_transactions
FOREIGN KEY (product_name)
REFERENCES public.products(product_name);

SELECT 
    p2.category,
    COUNT(DISTINCT t1.id) AS order_count
FROM transactions t1
JOIN products p1 
    ON t1.product_name = p1.product_name
JOIN transactions t2 
    ON t1.id = t2.id
JOIN products p2 
    ON t2.product_name = p2.product_name
WHERE p1.category = 'Televize'
  AND p2.category <> 'Televize'
GROUP BY p2.category
ORDER BY order_count DESC
LIMIT 5;