-- Question 1: How many stations does BigApple BikeShare company have? 
SELECT count(*) as NumberofStations
FROM stations;

-- Question 2: How many trips were taken on September 17th? 
SELECT count(*) as sept17trips
FROM trip_data
WHERE start_time::date = '2024-09-17';

-- Question 3: What percentage of bike trips used an e-bike?
SELECT (
    count(
      CASE
        WHEN bike_type = 'ebike' THEN 1
      END
    ) * 100.0
  ) / count(*) as ebike_percentage
FROM trip_data;

-- Question 4: which bike station had the most starting trips on that day? 
SELECT start_station_id,
  count(ride_id) as total_trips
FROM trip_data
GROUP BY start_station_id
ORDER BY total_trips DESC
LIMIT 1;

-- Question 5: What’s the average length of a bike trip? 
SELECT AVG(end_time::timestamp - start_time::timestamp) as AverageBikeTrip
FROM trip_data