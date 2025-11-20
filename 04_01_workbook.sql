-- Goal: transform census tract boundary files with UTM 18N projection
-- hint 1: the projection we would like to use for our project is UTM zone 18N (EPSG: 32618)
-- hint 2: working with projection ST_Transform() and ST_SetSRID - https://postgis.net/documentation/tips/st-set-or-transform/

/*
-> The wkb_geometry column is already in SRID 4326 (WGS84 latitude/longitude).
-> ST_SetSRID is used here as a safety measure to ensure the SRID is correctly assigned
   in case it was missing or incorrect.
-> ST_Transform then converts the coordinates from 4326 to 32618 (UTM zone 18N), producing
   projected coordinates suitable for distance and area calculations.
*/

alter table nyct2020
alter column wkb_geometry type geometry(MultiPolygon, 32618)
using ST_Transform(ST_SetSRID(wkb_geometry::geometry,4326), 32618);

-- To Find SRID of a Wkb column
SELECT ST_SRID(wkb_geometry) FROM nyct2020 LIMIT 1;

-- To view the wkb_geometry column values as Polygon(Multi-polygon)
SELECT ST_AsText(wkb_geometry) FROM nyct2020;