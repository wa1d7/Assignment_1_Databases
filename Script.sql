with classified_tickets as (
    select 
        t.ticket_id,
        t.flight_id,
        t.passenger_id,
        t.fare_class,
        t.price,
        'premium' as ticket_group
    from 
        tickets t
    where 
        t.fare_class in ('Business', 'First')
    union all
    select 
        t.ticket_id,
        t.flight_id,
        t.passenger_id,
        t.fare_class,
        t.price,
        'standard' as ticket_group
    from 
        tickets t
    where 
        t.fare_class in ('Economy', 'Premium Economy')
)
select 
    p.first_name,
    p.last_name,
    ac.model as aircraft_model,
    dep.city as departure_city,
    arr.city as arrival_city,
    ct.ticket_group,
    COUNT(ct.ticket_id) as total_tickets,
    SUM(ct.price) as total_spent
from 
    classified_tickets ct
join 
    passengers p on ct.passenger_id = p.passenger_id
join 
    flights f on ct.flight_id = f.flight_id
join 
    aircraft ac on f.aircraft_id = ac.aircraft_id
join 
    airports dep on f.departure_airport_id = dep.airport_id
join 
    airports arr on f.arrival_airport_id = arr.airport_id
where 
    f.scheduled_departure >= '2024-01-01'
group by 
    p.first_name,
    p.last_name,
    ac.model,
    dep.city,
    arr.city,
    ct.ticket_group
order by 
    total_spent desc;