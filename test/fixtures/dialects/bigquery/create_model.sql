CREATE MODEL mydataset.mymodel
OPTIONS (model_type = 'linear_reg', l1_reg = 0.5, early_stop = TRUE)
AS SELECT a, b AS label FROM mydataset.mytable;

CREATE OR REPLACE MODEL `myproject.mydataset.mymodel`
OPTIONS (
    model_type = 'dnn_classifier',
    hidden_units = [128, 64],
    class_weights = [STRUCT('yes', .2), STRUCT('no', .8)],
    learn_rate = HPARAM_RANGE(0.01, 0.1),
    dropout = HPARAM_CANDIDATES([0, 0.1]),
    input_label_cols = ['label']
)
AS (SELECT a, label FROM mydataset.mytable);

CREATE MODEL mydataset.mymodel
TRANSFORM (
    ML.FEATURE_CROSS(STRUCT(a, b)) AS cross_f,
    ML.QUANTILE_BUCKETIZE(c, 3) OVER () AS buckets,
    d + 1 AS e,
    label
)
OPTIONS (model_type = 'linear_reg', input_label_cols = ['label'])
AS SELECT * FROM mydataset.mytable;

CREATE MODEL IF NOT EXISTS mydataset.mymodel
TRANSFORM (* EXCEPT (a), CAST(a AS STRING) AS a)
OPTIONS (model_type = 'linear_reg')
AS SELECT a, b FROM mydataset.mytable;

CREATE OR REPLACE MODEL mydataset.gemini
REMOTE WITH CONNECTION DEFAULT
OPTIONS (endpoint = 'gemini-2.5-pro');

CREATE OR REPLACE MODEL mydataset.gemini
REMOTE WITH CONNECTION `myproject.us.myconnection`
OPTIONS (endpoint = 'gemini-2.5-pro');

CREATE MODEL mydataset.imported
OPTIONS (model_type = 'TENSORFLOW', model_path = 'gs://mybucket/model/*');

CREATE MODEL mydataset.arima
OPTIONS (
    model_type = 'ARIMA_PLUS',
    auto_arima = FALSE,
    non_seasonal_order = (0, 1, 5)
)
AS (
    training_data AS (SELECT ts, y FROM mydataset.mytable),
    custom_holiday AS (SELECT * FROM mydataset.holidays)
);
