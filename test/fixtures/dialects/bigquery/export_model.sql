EXPORT MODEL mydataset.mymodel OPTIONS (URI = 'gs://bucket/path/to/saved_model/');

EXPORT MODEL `myproject.mydataset.mymodel` OPTIONS (URI = 'gs://bucket/path/to/saved_model/');

EXPORT MODEL mydataset.mymodel OPTIONS (URI = 'gs://bucket/path/to/saved_model/', TRIAL_ID = 12);
