# BigQuery Partitioning and Clustering Notes

This project is a practical hands-on exercise in BigQuery focused on working with large datasets efficiently. The SQL queries in this folder were run in BigQuery and were part of a workflow-based learning process from Module Two, which can be referenced here: [Module 2 workflow Orchestration Repo](https://github.com/Edwin574/docker-sql-for-data-engineering/tree/wokflow_orchestration)

## What I worked on

I practiced several core data engineering concepts using public and external datasets, especially the yellow taxi trip data. The work involved:

- Creating an external table that points to files stored in Google Cloud Storage (GCS)
- Loading data into BigQuery tables in different formats
- Comparing non-partitioned and partitioned tables
- Creating partitioned and clustered tables
- Reviewing how BigQuery reduces the amount of data scanned during queries

## What I learned

### 1. External tables in BigQuery
An external table is a table definition that tells BigQuery where the data lives, without physically moving the data into BigQuery storage. In this case, the external table referenced CSV files stored in a GCS bucket.

This is useful because:
- You can query data directly from cloud storage without first importing it into a native BigQuery table
- It is helpful for working with large datasets and keeping storage costs lower
- It gives flexibility when the source data is still being maintained in external storage

### 2. Partitioning in BigQuery
Partitioning is a way of dividing a table into smaller, more manageable parts based on a column value, usually a date or timestamp. This helps BigQuery avoid scanning the entire table when a query only needs a small portion of the data.

In this project, the data was partitioned by the pickup date column, which is very useful because many queries filter by date ranges.

Why partitioning is important:
- It improves query performance
- It reduces the amount of data scanned
- It helps with query optimization and cost efficiency
- It makes large datasets easier to manage

Common partitioning strategies include:
- Time-unit partitioning using a date or timestamp column
- Ingestion time partitioning using the time data was ingested
- Integer range partitioning for numeric values

When using time-based partitioning, BigQuery supports daily, hourly, monthly, or yearly partitions depending on the use case. A table can have up to 4,000 partitions in BigQuery.

### 3. Clustering in BigQuery
Clustering is another optimization technique that helps BigQuery organize data within a table based on one or more columns. Instead of storing rows randomly, BigQuery groups related values together.

In this exercise, clustering was applied using the VendorID column. This means that rows with similar VendorID values are stored together, making certain queries faster.

Why clustering is useful:
- It improves performance for filtering and aggregation queries
- It helps BigQuery locate relevant rows more efficiently
- It is especially useful when queries often filter on the same columns

Some important notes about clustering:
- The order of the clustering columns matters
- The column order affects how the data is physically organized
- Clustering is most beneficial for large datasets
- Tables smaller than about 1 GB may not show a major performance gain from clustering
- You can define up to four clustering columns

## Practical takeaway

The main lesson from this exercise is that BigQuery performs best when data is organized in a way that matches how it is queried. In this case:
- Partitioning helped reduce scans for date-based queries
- Clustering helped improve performance for queries filtering on VendorID
- Using both techniques together can be very effective for large datasets

## Summary of what I managed to learn

This project helped me understand the difference between storing data in an external table and loading it into a native BigQuery table. I also learned how data organization techniques such as partitioning and clustering can significantly improve query performance and reduce costs.

Overall, I now have a better understanding of:
- How BigQuery works with external data in GCS
- Why partitioning is important for large tables
- How clustering improves query efficiency
- Why choosing the right table design matters for analytics workloads

This was a strong introduction to data engineering practices that are commonly used in real-world analytics platforms.


![alt text](GCP_Dashboard.png)