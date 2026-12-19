SELECT * from shp_shipments;
select
    COUNT(*) AS total_shipments
    from shp_shipments;
select
shipment_id, destination_city, dispatched_on, promised_on, delivered_on,
delivered_on - promised_on as  delay_days
from shp_shipments
where delivered_on > promised_on
order by delay_days desc;
select 
date_format(dispatched_on,'%Y-%m') as Shipment_month,
sum(freight_charge) as shipment_revenue
from shp_shipments
group by date_format(dispatched_on,'%Y-%m')
order by shipment_month;
select * from shp_warehouses;
select
w.warehouse_id,w.city,w.state,w.capacity_parcels_per_day,
count(s.shipment_id) as total_shipment,
round(avg(s.weight_kg), 2) as average_weight
from shp_warehouses as w
left join shp_shipments as s
on w.warehouse_id = s.origin_id
group by w.warehouse_id, w.city,w.state, w.capacity_parcels_per_day
order by total_shipment desc;
select
s.dispatched_on,w.warehouse_id, w.city, w.capacity_parcels_per_day,
count(s.shipment_id) as daily_shipments,
w.capacity_parcels_per_day
from shp_warehouses as w
inner join shp_shipments as s
on w.warehouse_id = s.origin_id
group by s.dispatched_on,w.warehouse_id,w.city, w.capacity_parcels_per_day
order by daily_shipments desc;
SELECT
    shipment_id,
    dispatched_on,
    promised_on,
    delivered_on,
    CASE
        WHEN delivered_on IS NULL or TRIM(CAST(delivered_on AS CHAR)) = '' THEN 'Pending delivery'
        WHEN promised_on IS NULL THEN 'Missing promised date'
        WHEN promised_on < dispatched_on THEN 'Invalid promised date'
        WHEN delivered_on < dispatched_on THEN 'Invalid delivery date'
        ELSE 'Valid'
    END AS data_quality_status
FROM shp_shipments;

