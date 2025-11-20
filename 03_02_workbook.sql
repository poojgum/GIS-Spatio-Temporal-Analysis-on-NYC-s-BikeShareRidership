-- Add a new column in trip_data to store the half-hour interval
 ALTER TABLE trip_data ADD halfhour_st_interval TIMESTAMP; 

-- Update the new column with half-hour intervals based on start_time
UPDATE trip_data
SET halfhour_st_interval = 
    DATE_TRUNC('hour', start_time::timestamp) + 
    INTERVAL '30 minutes' * FLOOR(EXTRACT(MINUTE FROM start_time::timestamp) / 30);

