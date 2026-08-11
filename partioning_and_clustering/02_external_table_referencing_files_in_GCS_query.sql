CREATE OR REPLACE EXTERNAL TABLE `terrsaform-stuff.taxi_dataset.external_yellow_tripdata`
OPTIONS (
    format = 'CSV',
    uris = [
        'gs://terrsaform-stuff-terraform-bucket/yellow_tripdata_2019-*.csv'
      
    ]
);