SELECT
    table_name,
    partition_id,
    total_rows
FROM `terrsaform-stuff.taxi_dataset.INFORMATION_SCHEMA.PARTITIONS`
WHERE table_name = 'yellow_tripdata_partitioned'
ORDER BY total_rows DESC;