--2

Select 'Lieferanten' As Kategorie, Count(*) As Anzahl
FROM suppliers

Union

Select 'Produkte' AS Kategorie, Count(*) As Anzahl
From products

Union

Select 'Bestellungen' As Kategorie, Count(*) As Anzahl
From purchase_orders

Union

Select 'Bestellpositionen' As Kategorie, Count(*) As Anzahl
From order_lines;

-- 3

Select supplier_name as Lieferant, Sum(quantity_ordered * unit_price_eur) as Einkaufsvolumen
From order_lines
Join purchase_orders
ON purchase_orders.order_id = order_lines.order_id
Join suppliers
ON purchase_orders.supplier_id = suppliers.supplier_id
Group By supplier_name
Order By Einkaufsvolumen DESC
Limit 5;

-- 4

SELECT Count(*)
From(
Select *
From order_lines
Join deliveries
On order_lines.order_line_id = deliveries.order_line_id
Group By order_lines.order_line_id
Having count(delivery_id) > 1
);

-- --> 191 Bestellpositionen die mehrere Lieferungen brauchen

-- 5

Select Count(*)
From(
Select order_lines.order_line_id as Bestellposition
From order_lines
Left Join deliveries
On order_lines.order_line_id = deliveries.order_line_id
Group By order_lines.order_line_id
HAVING COALESCE(SUM(quantity_delivered), 0) < quantity_ordered
);

-- --> Alles wurde vollständig geliefert

-- 6

Select order_lines.order_id, 
order_date, 
product_name, 
supplier_name, 
quantity_ordered, 
unit_price_eur
From order_lines
Left Join purchase_orders
On order_lines.order_id = purchase_orders.order_id
Left Join products
On order_lines.product_id = products.product_id
Left Join suppliers
On purchase_orders.supplier_id = suppliers.supplier_id;

-- 7

Select order_lines.order_line_id,
order_lines.promised_delivery_date,
MAX(deliveries.delivery_date) AS last_delivery_date,

Case
	When MAX(deliveries.delivery_date) IS NULL THEN NULL
	Else Round(
	julianday(MAX(deliveries.delivery_date)) - julianday(promised_delivery_date)
	,0)
	End	as delay_days

From order_lines
Left Join deliveries
On order_lines.order_line_id = deliveries.order_line_id
Group By order_lines.order_line_id;

-- 8

Select inventory_movements.product_id, product_name, (-1) * Sum(quantity) as Verbrauch
From inventory_movements
Join products
On inventory_movements.product_id = products.product_id
Where quantity < 0
Group By inventory_movements.product_id, products.product_name
Order by Verbrauch DESC
Limit 10;

--> Der Anfangsbestand wird durch die Where Bedingung nicht mit in den Verbrauch summiert 

-- 9

Select product_id, movement_id 
	movement_date, 
	quantity, 
	Sum(quantity) OVER (
	partition by product_id
	order by movement_date
	) as Kumulierter_Lagerbestand
From inventory_movements;


-- 10

WITH Lagerbewegungen AS (
    SELECT
        product_id,
        movement_date,
        SUM(quantity) OVER (
            PARTITION BY product_id
            ORDER BY movement_date
        ) AS kumulierter_bestand
    FROM inventory_movements
),

Aktueller_Bestand AS (
    SELECT
        product_id,
        kumulierter_bestand,
        ROW_NUMBER() OVER (
            PARTITION BY product_id
            ORDER BY movement_date DESC
        ) AS rn
    FROM Lagerbewegungen
)

SELECT
    Aktueller_Bestand.product_id,
    products.product_name,
    kumulierter_bestand AS aktueller_bestand,
    products.reorder_point AS Meldebestand,
    CASE
        WHEN kumulierter_bestand < products.reorder_point
            THEN 'Kritisch'
        ELSE 'Unkritisch'
    END AS Status
FROM Aktueller_Bestand
JOIN products
    ON products.product_id = Aktueller_Bestand.product_id
WHERE rn = 1;
