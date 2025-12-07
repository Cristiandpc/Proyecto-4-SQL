-- IntroBBDD.sql
-- Proyecto 4: SQL - Base de datos demo "bookings"

--------------------------------------------------
-- 1. Vuelos y su identificador con status 'On Time'
--------------------------------------------------
SELECT flight_id,
       flight_no,
       status
FROM bookings.flights
WHERE status = 'On Time';

--------------------------------------------------
-- 2. Reservas (bookings) con total_amount > 1.000.000
--------------------------------------------------
SELECT *
FROM bookings.bookings
WHERE total_amount > 1000000;

--------------------------------------------------
-- 3. Todos los datos de los modelos de avión
-- En la demo oficial la tabla se llama "aircrafts".
-- Si en tu BBDD sale "aircrafts_data" o similar, cambia el nombre aquí.
--------------------------------------------------
SELECT *
FROM bookings.aircrafts;

--------------------------------------------------
-- 4. Identificadores de vuelo que han volado con un Boeing 737
-- Código de modelo = '733'
--------------------------------------------------
SELECT f.flight_id,
       f.flight_no
FROM bookings.flights AS f
         JOIN bookings.aircrafts AS a
              ON f.aircraft_code = a.aircraft_code
WHERE a.aircraft_code = '733';

-- Alternativa equivalente sin JOIN explícito:
-- SELECT flight_id, flight_no
-- FROM bookings.flights
-- WHERE aircraft_code = '733';

--------------------------------------------------
-- 5. Información detallada de los tickets comprados
-- por personas que se llaman Irina
-- (el nombre del pasajero está en tickets.passenger_name)
--------------------------------------------------
SELECT *
FROM bookings.tickets
WHERE passenger_name ILIKE '%Irina%';

--------------------------------------------------
-- 6 (opcional). Ciudades con más de un aeropuerto
--------------------------------------------------
SELECT city,
       COUNT(*) AS num_airports
FROM bookings.airports
GROUP BY city
HAVING COUNT(*) > 1
ORDER BY num_airports DESC, city;

--------------------------------------------------
-- 7 (opcional). Número de vuelos por modelo de avión
--------------------------------------------------
SELECT a.model,
       COUNT(*) AS num_flights
FROM bookings.flights AS f
         JOIN bookings.aircrafts AS a
              ON f.aircraft_code = a.aircraft_code
GROUP BY a.model
ORDER BY num_flights DESC, a.model;

--------------------------------------------------
-- 8 (opcional). Reservas con más de un billete (varios pasajeros)
--------------------------------------------------
SELECT b.book_ref,
       b.book_date,
       b.total_amount,
       COUNT(t.ticket_no) AS num_tickets
FROM bookings.bookings AS b
         JOIN bookings.tickets AS t
              ON b.book_ref = t.book_ref
GROUP BY b.book_ref,
         b.book_date,
         b.total_amount
HAVING COUNT(t.ticket_no) > 1
ORDER BY num_tickets DESC, b.book_ref;

--------------------------------------------------
-- 9 (opcional). Vuelos con retraso de salida > 1 hora
-- (actual_departure - scheduled_departure > 1 hour)
--------------------------------------------------
SELECT flight_id,
       flight_no,
       scheduled_departure,
       actual_departure,
       (actual_departure - scheduled_departure) AS departure_delay
FROM bookings.flights
WHERE actual_departure IS NOT NULL
  AND (actual_departure - scheduled_departure) > INTERVAL '1 hour'
ORDER BY departure_delay DESC;
