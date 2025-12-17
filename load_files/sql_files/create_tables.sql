DROP TABLE IF EXISTS dim_rainfall_stations CASCADE;
CREATE TABLE dim_rainfall_stations
(
    id text,
    name text,
    latitude numeric,
    longitude numeric,
    subzone_code text,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS dim_wbgt_stations CASCADE;
CREATE TABLE dim_wbgt_stations
(
    id text,
    name text,
    town_center text,
    latitude numeric,
    longitude numeric,
    active_from timestamp without time zone,
    active_until timestamp without time zone,
    is_current boolean,
    scd_version numeric,
    location_key text,
    subzone_code text,
    PRIMARY KEY (location_key)
);

DROP TABLE IF EXISTS dim_pm25_stations CASCADE;
CREATE TABLE dim_pm25_stations
(
    id text,
    latitude numeric,
    longitude numeric,
    subzone_code text,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS dim_windspeed_stations CASCADE;
CREATE TABLE dim_windspeed_stations
(
    id text,
    name text,
    latitude numeric,
    longitude numeric,
    subzone_code text,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS dim_time CASCADE;
CREATE TABLE dim_time
(
    "timestamp" timestamp without time zone,
    year integer,
    month integer,
    day_of_week integer,
    hour integer,
    PRIMARY KEY ("timestamp")
);

DROP TABLE IF EXISTS dim_subzones CASCADE;
CREATE TABLE dim_subzones
(
    subzone_code text,
    subzone_description text,
    geometry text,
    town_code text,
    PRIMARY KEY (subzone_code)
);

DROP TABLE IF EXISTS dim_towns CASCADE;
CREATE TABLE dim_towns
(
    town_code text,
    town text,
    region_code text,
    PRIMARY KEY (town_code)
);


DROP TABLE IF EXISTS dim_regions CASCADE;
CREATE TABLE dim_regions
(
    region_code text,
    region text,
    PRIMARY KEY (region_code)
);

DROP TABLE IF EXISTS fact_wbgt CASCADE;
CREATE TABLE fact_wbgt
(
    location_key text,
    query_timestamp timestamp without time zone,
    wbgt_value numeric,
    PRIMARY KEY (location_key, query_timestamp)
);

DROP TABLE IF EXISTS fact_pm25 CASCADE;
CREATE TABLE fact_pm25
(
    station_id text,
    query_timestamp timestamp without time zone,
    pm25_value numeric,
    PRIMARY KEY (station_id, query_timestamp)
);

DROP TABLE IF EXISTS fact_rainfall CASCADE;
CREATE TABLE fact_rainfall
(
    station_id text,
    query_timestamp timestamp without time zone,
    rainfall_value numeric,
    PRIMARY KEY (station_id, query_timestamp)
);

DROP TABLE IF EXISTS fact_windspeed CASCADE;
CREATE TABLE fact_windspeed
(
    station_id text,
    query_timestamp timestamp without time zone,
    windspeed_value numeric,
    PRIMARY KEY (station_id, query_timestamp)
);

