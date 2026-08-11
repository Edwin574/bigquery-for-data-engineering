-- Create a non-partitioned table from the external table
CREATE OR REPLACE TABLE `terrsaform-stuff.taxi_dataset.yellow_tripdata_non_partitioned` AS
SELECT *
FROM `terrsaform-stuff.taxi_dataset.external_yellow_tripdata`;