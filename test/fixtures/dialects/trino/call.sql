CALL test(123, 'apple');

CALL test(name => 'apple', id => 123);

CALL catalog.schema.test();

CALL system.drop_stats('schema_name', 'table_name');

CALL system.create_empty_partition(
    schema_name => 'web',
    table_name => 'page_views',
    partition_columns => ARRAY['ds', 'country'],
    partition_values => ARRAY['2016-08-09', 'US']
);
