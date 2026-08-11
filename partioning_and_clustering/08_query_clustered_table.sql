SELECT count(*) as trips
FROM `terrsaform-stuff.taxi_dataset.yellow_tripdata_partitioned_clustered`
WHERE DATE(tpep_pickup_datetime) BETWEEN '2019-06-01' AND '2020-12-31'
  AND VendorID = 1;