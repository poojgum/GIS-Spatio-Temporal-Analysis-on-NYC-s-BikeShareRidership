-- goal: group trip data by both ttemporal and spatial dimensions 
-- task: create a new table named spatio_temporal_visualization_05_01 that includes 
--       total trip count by census tract and half hour intervals
-- HINT: ST_Within(), JOIN, GROUP BY


create table spatio_temporal_visualization_05_01 as
select halfhour_st_interval, 
	nyct2020.ogc_fid as census_tract, 
	nyct2020.wkb_geometry as geom,
	count(trip_data.ride_id) as trip_count
from
trip_data JOIN stations on trip_data.start_station_id = stations.station_id -- As "station" id is common between trip_data and stations
               JOIN nyct2020 on ST_Within(stations.geom, nyct2020.wkb_geometry) -- As "geom" column is common between stations and nyc2020
group by halfhour_st_interval, census_tract
order by census_tract, halfhour_st_interval;