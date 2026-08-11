SELECT DISTINCT(VendorID)
FROM `terrsaform-stuff.taxi_dataset.yellow_tripdata_non_partitioned`
WHERE DATE(tpep_pickup_datetime) BETWEEN '2019-06-01' AND '2019-06-30';