SELECT version();

CREATE TABLE transactions (
    "Time" DOUBLE PRECISION,
    "V1" DOUBLE PRECISION,
    "V2" DOUBLE PRECISION,
    "V3" DOUBLE PRECISION,
    "V4" DOUBLE PRECISION,
    "V5" DOUBLE PRECISION,
    "V6" DOUBLE PRECISION,
    "V7" DOUBLE PRECISION,
    "V8" DOUBLE PRECISION,
    "V9" DOUBLE PRECISION,
    "V10" DOUBLE PRECISION,
    "V11" DOUBLE PRECISION,
    "V12" DOUBLE PRECISION,
    "V13" DOUBLE PRECISION,
    "V14" DOUBLE PRECISION,
    "V15" DOUBLE PRECISION,
    "V16" DOUBLE PRECISION,
    "V17" DOUBLE PRECISION,
    "V18" DOUBLE PRECISION,
    "V19" DOUBLE PRECISION,
    "V20" DOUBLE PRECISION,
    "V21" DOUBLE PRECISION,
    "V22" DOUBLE PRECISION,
    "V23" DOUBLE PRECISION,
    "V24" DOUBLE PRECISION,
    "V25" DOUBLE PRECISION,
    "V26" DOUBLE PRECISION,
    "V27" DOUBLE PRECISION,
    "V28" DOUBLE PRECISION,
    "Amount" DOUBLE PRECISION,
    "Class" INTEGER
);

SELECT COUNT(*)
FROM transactions;

SELECT COUNT(*) - COUNT(DISTINCT
    ("Time", "V1", "V2", "V3", "V4", "V5", "V6",
     "V7", "V8", "V9", "V10", "V11", "V12", "V13",
     "V14", "V15", "V16", "V17", "V18", "V19", "V20",
     "V21", "V22", "V23", "V24", "V25", "V26", "V27",
     "V28", "Amount", "Class")
) AS duplicate_records
FROM transactions;

CREATE TABLE transactions_backup AS 
SELECT *
FROM transactions;

DELETE FROM transactions a
USING transactions b
WHERE a.ctid > b.ctid
AND a."Time" = b."Time"
AND a."V1" = b."V1"
AND a."V2" = b."V2"
AND a."V3" = b."V3"
AND a."V4" = b."V4"
AND a."V5" = b."V5"
AND a."V6" = b."V6"
AND a."V7" = b."V7"
AND a."V8" = b."V8"
AND a."V9" = b."V9"
AND a."V10" = b."V10"
AND a."V11" = b."V11"
AND a."V12" = b."V12"
AND a."V13" = b."V13"
AND a."V14" = b."V14"
AND a."V15" = b."V15"
AND a."V16" = b."V16"
AND a."V17" = b."V17"
AND a."V18" = b."V18"
AND a."V19" = b."V19"
AND a."V20" = b."V20"
AND a."V21" = b."V21"
AND a."V22" = b."V22"
AND a."V23" = b."V23"
AND a."V24" = b."V24"
AND a."V25" = b."V25"
AND a."V26" = b."V26"
AND a."V27" = b."V27"
AND a."V28" = b."V28"
AND a."Amount" = b."Amount"
AND a."Class" = b."Class";

SELECT COUNT(*)
FROM transactions;

SELECT 
	"Class",
	COUNT(*) AS total_transactions
FROM transactions
GROUP BY "Class"
ORDER BY "Class";

SELECT 
	COUNT(*) AS total_transactions,
	SUM(CASE WHEN "Class" = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
	ROUND(
		SUM(CASE WHEN "Class" = 1 THEN 1 ELSE 0 END) * 100
		/ COUNT(*), 4
	)AS fraud_transact
FROM transactions;

SELECT
	SUM("Amount") AS total_transaction_amount,
	SUM(CASE WHEN "Class" = 1 THEN "Amount" ELSE 0 END) AS total_fraud_amount,
	ROUND(
		(
			SUM(CASE WHEN "Class" = 1 THEN "Amount" ELSE 0 END)
			*100 / SUM("Amount")
		)::numeric,
		4
	)AS fraud_amount_percentage
FROM transactions;

SELECT 
	CASE
	WHEN "Amount" < 100 THEN 'Below 100'
	WHEN "Amount" BETWEEN 100 AND 500 THEN '100-500'
	ELSE 'Above 500'
	END AS amount_range,
	COUNT(*) AS fraud_transactions
FROM transactions
WHERE "Class" = 1
GROUP BY amount_range
ORDER BY fraud_transactions;

SELECT
	CASE
	WHEN "Amount" < 100 THEN 'Below 100'
	WHEN "Amount" BETWEEN 100 AND 500 THEN '100-500'
	ELSE 'Above 500'
	END AS amount_range,
	COUNT(*) AS total_transactions
FROM transactions
GROUP BY amount_range, "Class"
ORDER BY amount_range, "Class";

SELECT
	CASE
	WHEN "Amount" < 100 THEN 'Below 100'
	WHEN "Amount" BETWEEN 100 AND 500 THEN '100-500'
	ELSE 'Above 500'
	END AS amount_range,
	COUNT(*) AS total_transactions,
	SUM(CASE WHEN "Class" = 1 THEN 1 ELSE 0 END) AS fraud_count,
	ROUND(
		SUM(CASE WHEN "Class" = 1 THEN 1 ELSE 0 END) * 100.0
		/ COUNT(*),
		4
	)AS fraud_percentage
FROM transactions
GROUP BY amount_range
ORDER BY fraud_percentage DESC;

SELECT
	"Class",
	PERCENTILE_CONT(0.5)
	WITHIN GROUP(ORDER BY "Amount") AS median_amount
FROM transactions
GROUP BY "Class"
ORDER BY "Class";

SELECT
	"Class",
	ROUND(STDDEV("Amount")::numeric, 2)AS amount_std_deviation
FROM transactions
GROUP BY "Class"
ORDER BY "Class"

SELECT
	CASE
		WHEN "Time" < 21600 THEN '0-6 Hours'
		WHEN "Time" < 43200 THEN '6-12 Hours'
		WHEN "Time" < 64800 THEN '12-18 Hours'
		WHEN "Time" < 86400 THEN '18-24 Hours'
		ELSE '24+ Hours'
	END AS time_interval,
	"Class",
	COUNT(*) AS total_transactions
FROM transactions
GROUP BY time_interval, "Class"
ORDER BY time_interval, "Class";

SELECT
	CASE
		WHEN "Time" < 21600 THEN '0-6 Hours'
		WHEN "Time" < 43200 THEN '6-12 Hours'
		WHEN "Time" < 64800 THEN '12-18 Hours'
		WHEN "Time" < 86400 THEN '18-24 Hours'
		ELSE '24+ Hours'
	END AS time_interval,
	COUNT(*) AS total_transactions,
	SUM(CASE WHEN "Class" = 1 THEN 1 ELSE 0 END) AS fraud_count,
	ROUND(
		SUM(CASE WHEN "Class" = 1 THEN 1 ELSE 0 END) * 100.0
		/ COUNT(*),
		4
		)AS fraud_percentage
FROM transactions
GROUP BY time_interval
ORDER BY MIN("Time");

SELECT
	"Class",
	ROUND(AVG("Time")::numeric, 2) AS average_elapsed_seconds
FROM transactions
GROUP BY "Class"
ORDER BY "Class";

SELECT
	"Class",
	ROUND(
		PERCENTILE_CONT(0.5)
		WITHIN GROUP(ORDER BY "Time")::numeric,
		2
	)AS median_elapsed_seconds
FROM transactions
GROUP BY "Class"
ORDER BY "Class";

SELECT
	CORR("Amount", "Class") AS amount_class_correlation,
	CORR("Time", "Class") AS time_class_correlation
FROM transactions;

SELECT
    "Class",
    AVG("V1") AS avg_v1,
    AVG("V2") AS avg_v2,
    AVG("V3") AS avg_v3,
    AVG("V4") AS avg_v4,
    AVG("V5") AS avg_v5
FROM transactions
GROUP BY "Class"
ORDER BY "Class";

SELECT
    "Class",
    AVG("V6") AS avg_v6,
    AVG("V7") AS avg_v7,
    AVG("V8") AS avg_v8,
    AVG("V9") AS avg_v9,
    AVG("V10") AS avg_v10
FROM transactions
GROUP BY "Class"
ORDER BY "Class";

SELECT
    "Class",
    AVG("V11") AS avg_v11,
    AVG("V12") AS avg_v12,
    AVG("V13") AS avg_v13,
    AVG("V14") AS avg_v14,
    AVG("V15") AS avg_v15
FROM transactions
GROUP BY "Class"
ORDER BY "Class";

SELECT
    "Class",
    AVG("V16") AS avg_v16,
    AVG("V17") AS avg_v17,
    AVG("V18") AS avg_v18,
    AVG("V19") AS avg_v19,
    AVG("V20") AS avg_v20
FROM transactions
GROUP BY "Class"
ORDER BY "Class";

SELECT
    "Class",
    AVG("V21") AS avg_v21,
    AVG("V22") AS avg_v22,
    AVG("V23") AS avg_v23,
    AVG("V24") AS avg_v24,
    AVG("V25") AS avg_v25
FROM transactions
GROUP BY "Class"
ORDER BY "Class";

SELECT
    "Class",
    AVG("V26") AS avg_v26,
    AVG("V27") AS avg_v27,
    AVG("V28") AS avg_v28
FROM transactions
GROUP BY "Class"
ORDER BY "Class";

WITH transaction_summary AS(
	SELECT
		COUNT(*) AS total_transactions,
		SUM(CASE WHEN "Class" = 1 THEN 1 ELSE 0 END) AS fraud_count
	FROM transactions
	)
	SELECT
		total_transactions,
		fraud_count,
		ROUND(
			fraud_count * 100.0 / total_transactions,
			4
		)AS fraud_percentage
FROM transaction_summary;

WITH amount_analysis AS (
    SELECT
        CASE
            WHEN "Amount" < 100 THEN 'Below 100'
            WHEN "Amount" <= 500 THEN '100-500'
            ELSE 'Above 500'
        END AS amount_range,
        "Class"
    FROM transactions
)
SELECT
    amount_range,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN "Class" = 1 THEN 1 ELSE 0 END) AS fraud_count,
    ROUND(
        SUM(CASE WHEN "Class" = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        4
    ) AS fraud_percentage
FROM amount_analysis
GROUP BY amount_range
ORDER BY fraud_percentage DESC;

SELECT
    "Amount",
    "Class"
FROM transactions
WHERE "Amount" > (
    SELECT AVG("Amount")
    FROM transactions
);

SELECT COUNT(*) AS total_rows
FROM (
    SELECT "Amount"
    FROM transactions
    WHERE "Amount" > (
        SELECT AVG("Amount")
        FROM transactions
    )
) AS subquery_result;

SELECT COUNT(*) AS above_average_fraud_count
FROM transactions
WHERE "Class" = 1
AND "Amount" > (
    SELECT AVG("Amount")
    FROM transactions
    WHERE "Class" = 1
);

SELECT
    "Class",
    "Amount",
    COUNT(*) OVER(
        PARTITION BY "Class"
    ) AS class_total_transactions
FROM transactions
LIMIT 10;

SELECT
    "Class",
    "Amount",
    ROW_NUMBER() OVER(
        PARTITION BY "Class"
        ORDER BY "Amount" DESC
    ) AS transaction_rank
FROM transactions
LIMIT 10;

SELECT 
	"Time",
	"Amount",
	LAG("Amount") OVER(
		ORDER BY "Time"
	) AS previous_amount,
	"Amount" - LAG("Amount") OVER(
		ORDER BY "Time"
	) AS amount_difference
FROM transactions
LIMIT 10;

SELECT
    "Time",
    "Amount",
    LEAD("Amount") OVER(
        ORDER BY "Time"
    ) AS next_amount
FROM transactions
LIMIT 10;