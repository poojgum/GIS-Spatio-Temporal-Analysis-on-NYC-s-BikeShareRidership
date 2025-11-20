-- Objective: determine how many bike trips started in each census tract.

-- Step 1: assign each bike station to the appropriate census tract using a spatial join

SELECT s.station_id, nyc.ogc_fid, ST_AsText(s.geom) AS geom_point  --ogc_fid stands for open geospatial consortium feature id 
FROM stations AS s JOIN nyct2020 AS nyc
ON ST_WITHIN(s.geom, nyc.wkb_geometry);

-- Step 2: joining stations with trip data
WITH station_census AS (
  SELECT s.station_id, nyc.ogc_fid, ST_AsText(s.geom) AS geom_point
  FROM stations AS s JOIN nyct2020 AS nyc
  ON ST_WITHIN(s.geom, nyc.wkb_geometry)
)

SELECT t.ride_id, t.halfhour_st_interval, t.start_station_id, sc.ogc_fid
FROM trip_data AS t LEFT JOIN station_census AS sc
ON t.start_station_id = sc.station_id; P

-- Step 3: grouping and counting trips by census tract 

WITH station_census AS (
  SELECT s.station_id, nyc.ogc_fid, ST_AsText(s.geom) AS geom_point, ST_AsText(nyc.wkb_geometry) AS wkb_geom 
  FROM stations AS s JOIN nyct2020 AS nyc
  ON ST_WITHIN(s.geom, nyc.wkb_geometry)
)

SELECT COUNT(t.ride_id) AS trip_count, sc.ogc_fid, sc.wkb_geom
FROM trip_data AS t LEFT JOIN station_census AS sc
ON t.start_station_id = sc.station_id

GROUP BY sc.ogc_fid, sc.wkb_geom
ORDER BY trip_count DESC; 

-- Step 4: save as table for visualization 

CREATE TABLE ct_trip_count AS
WITH station_census AS (
  SELECT 
    s.station_id,
    nyc.ogc_fid,
    s.geom AS station_geom,
    nyc.wkb_geometry AS census_geom
  FROM stations AS s 
  JOIN nyct2020 AS nyc
    ON ST_WITHIN(s.geom, nyc.wkb_geometry)
)
SELECT 
    COUNT(t.ride_id) AS trip_count,
    sc.ogc_fid,
    sc.census_geom AS geom
FROM trip_data AS t
LEFT JOIN station_census AS sc
  ON t.start_station_id = sc.station_id
GROUP BY sc.ogc_fid, sc.census_geom
ORDER BY trip_count DESC;

