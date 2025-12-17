ALTER TABLE IF EXISTS dim_pm25_stations
    ADD FOREIGN KEY (subzone_code)
    REFERENCES dim_subzones (subzone_code) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS dim_rainfall_stations
    ADD FOREIGN KEY (subzone_code)
    REFERENCES dim_subzones (subzone_code) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS dim_wbgt_stations
    ADD FOREIGN KEY (subzone_code)
    REFERENCES dim_subzones (subzone_code) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS dim_windspeed_stations
    ADD FOREIGN KEY (subzone_code)
    REFERENCES dim_subzones (subzone_code) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS fact_pm25
    ADD FOREIGN KEY (station_id)
    REFERENCES dim_pm25_stations (id) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS fact_rainfall
    ADD FOREIGN KEY (station_id)
    REFERENCES dim_rainfall_stations (id) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS fact_windspeed
    ADD FOREIGN KEY (station_id)
    REFERENCES dim_windspeed_stations (id) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS fact_wbgt
    ADD FOREIGN KEY (location_key)
    REFERENCES dim_wbgt_stations (location_key) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS fact_wbgt
    ADD FOREIGN KEY (query_timestamp)
    REFERENCES dim_time (timestamp) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS fact_rainfall
    ADD FOREIGN KEY (query_timestamp)
    REFERENCES dim_time (timestamp) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS fact_pm25
    ADD FOREIGN KEY (query_timestamp)
    REFERENCES dim_time (timestamp) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS fact_windspeed
    ADD FOREIGN KEY (query_timestamp)
    REFERENCES dim_time (timestamp) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS dim_towns
    ADD FOREIGN KEY (region_code)
    REFERENCES dim_regions (region_code) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

ALTER TABLE IF EXISTS dim_subzones
    ADD FOREIGN KEY (town_code)
    REFERENCES dim_towns (town_code) MATCH FULL
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;