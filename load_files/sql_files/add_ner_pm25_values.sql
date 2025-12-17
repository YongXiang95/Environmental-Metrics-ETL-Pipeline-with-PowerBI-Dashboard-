-- Creating keys for data model to link new NER values to regions

-- Create NER town (only if it doesn't exist)
INSERT INTO dim_towns (town_code, town, region_code)
VALUES ('NER_TOWN', 'Synthetic Town for NER Region', 'NER')
ON CONFLICT (town_code) DO NOTHING;

-- Create NER subzone (only if it doesn't exist)
INSERT INTO dim_subzones (subzone_code, subzone_description, town_code, geometry)
VALUES ('NER_SUBZONE', 'Synthetic Subzone for NER Region', 'NER_TOWN', NULL)
ON CONFLICT (subzone_code) DO NOTHING;

-- Create synthetic PM2.5 station for NER
INSERT INTO dim_pm25_stations (id, latitude, longitude, subzone_code)
VALUES ('NER001', NULL, NULL, 'NER_SUBZONE')
ON CONFLICT (id) DO NOTHING;

-- insert estimated NER pm25 values into fact_pm25
INSERT INTO fact_pm25 (station_id, query_timestamp, pm25_value)
-- estimate NER values for pm25
	WITH pm25_joined AS (
		SELECT dr.region_code, query_timestamp, pm25_value
		FROM fact_pm25 fp
		JOIN dim_pm25_stations dps
		ON fp.station_id = dps.id
		JOIN dim_subzones
		USING (subzone_code)
		JOIN dim_towns
		USING (town_code)
		JOIN dim_regions dr
		USING (region_code)
	),
	
	ner_values AS (
		SELECT query_timestamp, AVG(pm25_value) AS pm25_value
		FROM pm25_joined
		WHERE region_code IN ('CR', 'NR', 'ER')
		GROUP BY query_timestamp
	)
	SELECT 
	    'NER001' AS station_id,
	    query_timestamp,
	    pm25_value
	FROM ner_values;



