CREATE SCHEMA dataset_name;

CREATE SCHEMA IF NOT EXISTS project_name.dataset_name
DEFAULT COLLATE 'und:ci'
OPTIONS(description="example");

CREATE EXTERNAL SCHEMA mydataset
WITH CONNECTION myproject.`aws-us-east-1`.myconnection
  OPTIONS (
    external_source = 'aws-glue://arn:aws:glue:us-east-1:123456789:database/test_database',
    location = 'aws-us-east-1');

CREATE EXTERNAL SCHEMA IF NOT EXISTS myproject.spanner_dataset
  OPTIONS (
    external_source = 'google-cloudspanner:/projects/myproject/instances/myinstance/databases/mydatabase',
    location = 'us-central1');
