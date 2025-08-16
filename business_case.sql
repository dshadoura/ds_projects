/*
 The below SQL code is used for completing the analysis of the Business Case study for Payhawk. 
 The data from the excel file was imported to PostgresSQL database whithout any adjustments being done beforethat
 in table payhawk.business_case_data.
 */





--- DATA QUALITY ---

-- 1) Checking for duplicates and NULL values

SELECT
    COUNT(trial_id) AS count_records,

    -- Unique trial IDs
    COUNT(DISTINCT trial_id) AS count_unique_trial_ids,

 
    -- Null or empty checks
    COUNT(CASE WHEN trial_id IS NULL THEN 1 END) AS no_trial_id_cnt,
    COUNT(CASE WHEN company_id IS NULL THEN 1 END) AS no_company_id_cnt,
    COUNT(CASE WHEN lead_id IS NULL THEN 1 END) AS no_lead_id_cnt,
    COUNT(CASE WHEN existing_customer IS NULL OR existing_customer = '' THEN 1 END) AS no_existing_customer_cnt,
    COUNT(CASE WHEN first_trial IS NULL OR first_trial = '' THEN 1 END) AS no_first_trial_cnt,
    COUNT(CASE WHEN phone_provided IS NULL OR phone_provided = '' THEN 1 END) AS no_phone_provided_cnt,
    COUNT(CASE WHEN trial_email_response IS NULL OR trial_email_response = '' THEN 1 END) AS no_trial_email_response_cnt,
    COUNT(CASE WHEN trial_has_demo IS NULL OR trial_has_demo = '' THEN 1 END) AS no_trial_has_demo_cnt,
    COUNT(CASE WHEN trial_has_email_sent IS NULL OR trial_has_email_sent = '' THEN 1 END) AS no_trial_has_email_sent_cnt,
    COUNT(CASE WHEN trial_has_support_ticket IS NULL OR trial_has_support_ticket = '' THEN 1 END) AS no_trial_has_support_ticket_cnt,
    COUNT(CASE WHEN trial_product IS NULL OR trial_product = '' THEN 1 END) AS no_trial_product_cnt,
    COUNT(CASE WHEN trial_purchase IS NULL OR trial_purchase = '' THEN 1 END) AS no_trial_purchase_cnt,
    COUNT(CASE WHEN trial_region IS NULL OR trial_region = '' THEN 1 END) AS no_trial_region_cnt,
    COUNT(CASE WHEN trial_source IS NULL OR trial_source = '' THEN 1 END) AS no_trial_source_cnt,
    COUNT(CASE WHEN trial_date IS NULL THEN 1 END) AS no_trial_date_cnt,
    COUNT(CASE WHEN trial_date_end IS NULL THEN 1 END) AS no_trial_date_end_cnt
FROM payhawk.business_case_data;



-- 2) Checking if the issue with duplicates and records without company_id was present during the whole year

SELECT	
	DATE_TRUNC('month',trial_date)::DATE as trial_month, -- Aggregating by trial month and casting to date so the date
	COUNT(trial_id) as count_records,
	COUNT(DISTINCT trial_id) as count_unique_trial_ids,
	COUNT(CASE WHEN company_id is null then trial_id END) AS null_company_id_cnt
FROM payhawk.business_case_data
GROUP BY 1
ORDER BY 1;




-- 3) Creating a new tables with clean data which we can use for the analysis

CREATE TABLE  payhawk.business_case_data_clean AS 

SELECT 
	DISTINCT trial_id,
		company_id,
		lead_id,
		existing_customer,
		first_trial,
		phone_provided,
		email_type,
		trial_email_response,
		trial_has_demo,
		trial_has_email_sent,
		trial_has_support_ticket,
		trial_product,
		trial_purchase,
		trial_region,
		trial_source,
		trial_to_demo_days,
		trial_to_email_response_days,
		trial_to_purchase_days,
		trial_date,
		trial_date_end
FROM payhawk.business_case_data;



--- CALCULATIONS FOR ANALYSIS ----


--- Number of trials, purchases and purchase rate by trial month

SELECT
        DATE_TRUNC('month', trial_date) AS month, -- Aggregating the data per trial_month
        COUNT(trial_id)                                        AS trials, -- Total number of trials
        COUNT(CASE WHEN trial_purchase = 'Purchase' THEN 1 END) AS purchases, -- Number of trials with purchases, i.e. Number of purcases
        -- Monthly purchase rate: Number of trials with purchases / Total number of trials
        ROUND(COUNT(CASE WHEN trial_purchase = 'Purchase' THEN 1 END)::NUMERIC / COUNT(trial_id)::NUMERIC,2)  AS purchase_rate
    FROM payhawk.business_case_data_clean
    GROUP BY 1;



--- Average, Median and Quartiles for Trial to Purchae (Days)

-- 1) Calculating average, median and quartiles for trial to purchase days
WITH stats AS (
    SELECT
        ROUND(AVG(trial_to_purchase_days)::numeric, 2) AS avg_days, 
        PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY trial_to_purchase_days) AS q1, 
        PERCENTILE_CONT(0.5)  WITHIN GROUP (ORDER BY trial_to_purchase_days) AS median, 
        PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY trial_to_purchase_days) AS q3 
    FROM payhawk.business_case_data_clean
    WHERE trial_to_purchase_days IS NOT NULL
),

-- 2) Calculating the number of trials that had unusually long or short times to purchase
outliers AS (
    SELECT
        COUNT(trial_id) AS outlier_count 
    FROM payhawk.business_case_data_clean, stats
    WHERE trial_to_purchase_days IS NOT NULL
      AND (trial_to_purchase_days < (q1 - 1.5 * (q3 - q1))
        OR trial_to_purchase_days > (q3 + 1.5 * (q3 - q1)))
)

-- 3) Putting it all together
SELECT s.*, o.outlier_count
FROM stats s
CROSS JOIN outliers o;



--- Projections

WITH
-- 1) Number of trials, purchases and purchase rate by trial month
monthly_totals AS (
    SELECT
        DATE_TRUNC('month', trial_date) AS month, -- Aggregating the data per trial_month
        COUNT(trial_id)                                        AS trials, -- Total number of trials
        COUNT(CASE WHEN trial_purchase = 'Purchase' THEN 1 END) AS purchases, -- Number of trials with purchases, i.e. Number of purcases
        
        -- Monthly purchase rate: Number of trials with purchases / Total number of trials
        COUNT(CASE WHEN trial_purchase = 'Purchase' THEN 1 END) / COUNT(trial_id)  AS purchase_rate
    FROM payhawk.business_case_data_clean
    GROUP BY 1
),

-- 2) Historical records (max trials, purchases, and purchase rate)
record_highs AS (
    SELECT
        MAX(trials)                         AS max_trials,
        MAX(purchases)                      AS max_purchases,
        MAX(purchase_rate)              AS max_purchase_rate
    FROM monthly_totals
),

-- 3) June 2022 MTD counts & elapsed days
june_mtd AS (
    SELECT
        COUNT(trial_id)                                        AS trials_mtd,
        COUNT(CASE WHEN trial_purchase = 'Purchase' THEN 1 END) AS purchases_mtd,
        COUNT(DISTINCT trial_date) as days_elapsed
    FROM payhawk.business_case_data_clean
    WHERE trial_date BETWEEN '2022-06-01' AND '2022-06-12'

),

-- 4) Pace & projections for June
projections AS (
    SELECT
        trials_mtd,
        purchases_mtd,
        days_elapsed,
        ROUND(trials_mtd::numeric    / NULLIF(days_elapsed,0), 2) AS trials_per_day,
        ROUND(purchases_mtd::numeric / NULLIF(days_elapsed,0), 2) AS purchases_per_day,
        -- 30 days in June
        ROUND((trials_mtd::numeric    / NULLIF(days_elapsed,0)) * 30, 0) AS projected_trials,
        ROUND((purchases_mtd::numeric / NULLIF(days_elapsed,0)) * 30, 0) AS projected_purchases,
        -- MTD purchase rate (%)
        ROUND(100.0 * purchases_mtd::numeric / NULLIF(trials_mtd,0), 2)  AS purchase_rate_mtd_pct
    FROM june_mtd
),

-- 5) Compute projected purchase rate (%)
projections_with_rate AS (
    SELECT
        p.*,
        ROUND(100.0 * projected_purchases::numeric / NULLIF(projected_trials,0), 2)
            AS projected_purchase_rate
    FROM projections p
)

-- 6) Final output + on-track flags (including purchase rate)
SELECT
    pwr.trials_mtd,
    pwr.purchases_mtd,
    pwr.days_elapsed,
    pwr.trials_per_day,
    pwr.purchases_per_day,
    pwr.projected_trials,
    pwr.projected_purchases,
    pwr.purchase_rate_mtd_pct,
    pwr.projected_purchase_rate,
    r.max_trials,
    r.max_purchases,
    r.max_purchase_rate,
    CASE WHEN pwr.projected_trials > r.max_trials THEN 'Yes' ELSE 'No' END AS on_track_trials_record,
    CASE WHEN pwr.projected_purchases > r.max_purchases THEN 'Yes' ELSE 'No' END AS on_track_purchases_record,
    CASE WHEN pwr.projected_purchase_rate > r.max_purchase_rate THEN 'Yes' ELSE 'No' END AS on_track_purchase_rate_record
FROM projections_with_rate pwr
CROSS JOIN record_highs r;

select * from payhawk.business_case_data bcd 
limit 10;




