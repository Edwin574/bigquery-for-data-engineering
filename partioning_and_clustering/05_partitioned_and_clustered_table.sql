CREATE OR REPLACE TABLE `terrsaform-stuff.taxi_dataset.yellow_tripdata_partitioned_clustered`
PARTITION BY DATE(tpep_pickup_datetime)
CLUSTER BY VendorID AS
SELECT *
FROM `terrsaform-stuff.taxi_dataset.external_yellow_tripdata`;