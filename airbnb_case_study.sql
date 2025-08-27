-- ==========================================================
-- DATA QUALITY CHECKS
-- ==========================================================

-- Duplicate ROWS and null values
SELECT 
    'SUM(CASE WHEN ' || name || ' IS NULL THEN 1 ELSE 0 END) AS null_' || name || ',' 
FROM pragma_table_info('listings_detailed');

SELECT
COUNT(id) AS count_records,
COUNT(DISTINCT id) AS count_unique_listings,
SUM(CASE WHEN id IS NULL THEN 1 ELSE 0 END) AS null_id,
SUM(CASE WHEN listing_url IS NULL THEN 1 ELSE 0 END) AS null_listing_url,
SUM(CASE WHEN scrape_id IS NULL THEN 1 ELSE 0 END) AS null_scrape_id,
SUM(CASE WHEN last_scraped IS NULL THEN 1 ELSE 0 END) AS null_last_scraped,
SUM(CASE WHEN source IS NULL THEN 1 ELSE 0 END) AS null_source,
SUM(CASE WHEN name IS NULL THEN 1 ELSE 0 END) AS null_name,
SUM(CASE WHEN description IS NULL THEN 1 ELSE 0 END) AS null_description,
SUM(CASE WHEN neighborhood_overview IS NULL THEN 1 ELSE 0 END) AS null_neighborhood_overview,
SUM(CASE WHEN picture_url IS NULL THEN 1 ELSE 0 END) AS null_picture_url,
SUM(CASE WHEN host_id IS NULL THEN 1 ELSE 0 END) AS null_host_id,
SUM(CASE WHEN host_url IS NULL THEN 1 ELSE 0 END) AS null_host_url,
SUM(CASE WHEN host_name IS NULL THEN 1 ELSE 0 END) AS null_host_name,
SUM(CASE WHEN host_since IS NULL THEN 1 ELSE 0 END) AS null_host_since,
SUM(CASE WHEN host_location IS NULL THEN 1 ELSE 0 END) AS null_host_location,
SUM(CASE WHEN host_about IS NULL THEN 1 ELSE 0 END) AS null_host_about,
SUM(CASE WHEN host_response_time IS NULL THEN 1 ELSE 0 END) AS null_host_response_time,
SUM(CASE WHEN host_response_rate IS NULL THEN 1 ELSE 0 END) AS null_host_response_rate,
SUM(CASE WHEN host_acceptance_rate IS NULL THEN 1 ELSE 0 END) AS null_host_acceptance_rate,
SUM(CASE WHEN host_is_superhost IS NULL THEN 1 ELSE 0 END) AS null_host_is_superhost,
SUM(CASE WHEN host_thumbnail_url IS NULL THEN 1 ELSE 0 END) AS null_host_thumbnail_url,
SUM(CASE WHEN host_picture_url IS NULL THEN 1 ELSE 0 END) AS null_host_picture_url,
SUM(CASE WHEN host_neighbourhood IS NULL THEN 1 ELSE 0 END) AS null_host_neighbourhood,
SUM(CASE WHEN host_listings_count IS NULL THEN 1 ELSE 0 END) AS null_host_listings_count,
SUM(CASE WHEN host_total_listings_count IS NULL THEN 1 ELSE 0 END) AS null_host_total_listings_count,
SUM(CASE WHEN host_verifications IS NULL THEN 1 ELSE 0 END) AS null_host_verifications,
SUM(CASE WHEN host_has_profile_pic IS NULL THEN 1 ELSE 0 END) AS null_host_has_profile_pic,
SUM(CASE WHEN host_identity_verified IS NULL THEN 1 ELSE 0 END) AS null_host_identity_verified,
SUM(CASE WHEN neighbourhood IS NULL THEN 1 ELSE 0 END) AS null_neighbourhood,
SUM(CASE WHEN neighbourhood_cleansed IS NULL THEN 1 ELSE 0 END) AS null_neighbourhood_cleansed,
SUM(CASE WHEN neighbourhood_group_cleansed IS NULL THEN 1 ELSE 0 END) AS null_neighbourhood_group_cleansed,
SUM(CASE WHEN latitude IS NULL THEN 1 ELSE 0 END) AS null_latitude,
SUM(CASE WHEN longitude IS NULL THEN 1 ELSE 0 END) AS null_longitude,
SUM(CASE WHEN property_type IS NULL THEN 1 ELSE 0 END) AS null_property_type,
SUM(CASE WHEN room_type IS NULL THEN 1 ELSE 0 END) AS null_room_type,
SUM(CASE WHEN accommodates IS NULL THEN 1 ELSE 0 END) AS null_accommodates,
SUM(CASE WHEN bathrooms IS NULL THEN 1 ELSE 0 END) AS null_bathrooms,
SUM(CASE WHEN bathrooms_text IS NULL THEN 1 ELSE 0 END) AS null_bathrooms_text,
SUM(CASE WHEN bedrooms IS NULL THEN 1 ELSE 0 END) AS null_bedrooms,
SUM(CASE WHEN beds IS NULL THEN 1 ELSE 0 END) AS null_beds,
SUM(CASE WHEN amenities IS NULL THEN 1 ELSE 0 END) AS null_amenities,
SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS null_price,
SUM(CASE WHEN minimum_nights IS NULL THEN 1 ELSE 0 END) AS null_minimum_nights,
SUM(CASE WHEN maximum_nights IS NULL THEN 1 ELSE 0 END) AS null_maximum_nights,
SUM(CASE WHEN minimum_minimum_nights IS NULL THEN 1 ELSE 0 END) AS null_minimum_minimum_nights,
SUM(CASE WHEN maximum_minimum_nights IS NULL THEN 1 ELSE 0 END) AS null_maximum_minimum_nights,
SUM(CASE WHEN minimum_maximum_nights IS NULL THEN 1 ELSE 0 END) AS null_minimum_maximum_nights,
SUM(CASE WHEN maximum_maximum_nights IS NULL THEN 1 ELSE 0 END) AS null_maximum_maximum_nights,
SUM(CASE WHEN minimum_nights_avg_ntm IS NULL THEN 1 ELSE 0 END) AS null_minimum_nights_avg_ntm,
SUM(CASE WHEN maximum_nights_avg_ntm IS NULL THEN 1 ELSE 0 END) AS null_maximum_nights_avg_ntm,
SUM(CASE WHEN calendar_updated IS NULL THEN 1 ELSE 0 END) AS null_calendar_updated,
SUM(CASE WHEN has_availability IS NULL THEN 1 ELSE 0 END) AS null_has_availability,
SUM(CASE WHEN availability_30 IS NULL THEN 1 ELSE 0 END) AS null_availability_30,
SUM(CASE WHEN availability_60 IS NULL THEN 1 ELSE 0 END) AS null_availability_60,
SUM(CASE WHEN availability_90 IS NULL THEN 1 ELSE 0 END) AS null_availability_90,
SUM(CASE WHEN availability_365 IS NULL THEN 1 ELSE 0 END) AS null_availability_365,
SUM(CASE WHEN calendar_last_scraped IS NULL THEN 1 ELSE 0 END) AS null_calendar_last_scraped,
SUM(CASE WHEN number_of_reviews IS NULL THEN 1 ELSE 0 END) AS null_number_of_reviews,
SUM(CASE WHEN number_of_reviews_ltm IS NULL THEN 1 ELSE 0 END) AS null_number_of_reviews_ltm,
SUM(CASE WHEN number_of_reviews_l30d IS NULL THEN 1 ELSE 0 END) AS null_number_of_reviews_l30d,
SUM(CASE WHEN availability_eoy IS NULL THEN 1 ELSE 0 END) AS null_availability_eoy,
SUM(CASE WHEN number_of_reviews_ly IS NULL THEN 1 ELSE 0 END) AS null_number_of_reviews_ly,
SUM(CASE WHEN estimated_occupancy_l365d IS NULL THEN 1 ELSE 0 END) AS null_estimated_occupancy_l365d,
SUM(CASE WHEN estimated_revenue_l365d IS NULL THEN 1 ELSE 0 END) AS null_estimated_revenue_l365d,
SUM(CASE WHEN first_review IS NULL THEN 1 ELSE 0 END) AS null_first_review,
SUM(CASE WHEN last_review IS NULL THEN 1 ELSE 0 END) AS null_last_review,
SUM(CASE WHEN review_scores_rating IS NULL THEN 1 ELSE 0 END) AS null_review_scores_rating,
SUM(CASE WHEN review_scores_accuracy IS NULL THEN 1 ELSE 0 END) AS null_review_scores_accuracy,
SUM(CASE WHEN review_scores_cleanliness IS NULL THEN 1 ELSE 0 END) AS null_review_scores_cleanliness,
SUM(CASE WHEN review_scores_checkin IS NULL THEN 1 ELSE 0 END) AS null_review_scores_checkin,
SUM(CASE WHEN review_scores_communication IS NULL THEN 1 ELSE 0 END) AS null_review_scores_communication,
SUM(CASE WHEN review_scores_location IS NULL THEN 1 ELSE 0 END) AS null_review_scores_location,
SUM(CASE WHEN review_scores_value IS NULL THEN 1 ELSE 0 END) AS null_review_scores_value,
SUM(CASE WHEN license IS NULL THEN 1 ELSE 0 END) AS null_license,
SUM(CASE WHEN instant_bookable IS NULL THEN 1 ELSE 0 END) AS null_instant_bookable,
SUM(CASE WHEN calculated_host_listings_count IS NULL THEN 1 ELSE 0 END) AS null_calculated_host_listings_count,
SUM(CASE WHEN calculated_host_listings_count_entire_homes IS NULL THEN 1 ELSE 0 END) AS null_calculated_host_listings_count_entire_homes,
SUM(CASE WHEN calculated_host_listings_count_private_rooms IS NULL THEN 1 ELSE 0 END) AS null_calculated_host_listings_count_private_rooms,
SUM(CASE WHEN calculated_host_listings_count_shared_rooms IS NULL THEN 1 ELSE 0 END) AS null_calculated_host_listings_count_shared_rooms,
SUM(CASE WHEN reviews_per_month IS NULL THEN 1 ELSE 0 END) AS null_reviews_per_month
FROM listings_detailed;
-- No duplicate rows
-- Rwos with some missing information, including price

-- Comparing review numers and dates
WITH reviews_double_check AS (
SELECT
	ld.id AS listing_id,
	SUM(CASE
        WHEN r.date <= '2024-12-31'
        AND r.date >= '2024-01-01'
        THEN 1 ELSE 0 END) AS reviews_ly_c,
	ld.number_of_reviews_ly,
	SUM(CASE
        WHEN r.date >= DATE(ld.last_scraped, '-365 days')
        THEN 1 ELSE 0 END) AS reviews_l365d_c,
	SUM(CASE
        WHEN r.date >= DATE(ld.last_scraped, '-30 days')
        THEN 1 ELSE 0 END) AS reviews_l30d_c,
	ld.number_of_reviews_l30d,
	SUM(CASE
        WHEN r.date >= DATE(ld.last_scraped, '-12 months')
        THEN 1 ELSE 0 END) AS reviews_ltm_c,
	ld.number_of_reviews_ltm,
	COUNT(r.listing_id) AS reviews_c,
	ld.number_of_reviews,
	ld.first_review ,
	MIN(r.date) AS first_review_c,
	ld.last_review ,
	MAX(r.date) AS last_review_c
FROM
	listings_detailed AS ld
JOIN reviews_detailed AS r
  ON
	r.listing_id = ld.id
GROUP BY
	1
ORDER BY
	2 DESC
  )
  SELECT
	SUM(CASE WHEN reviews_ly_c != number_of_reviews_ly THEN 1 ELSE 0 END) AS ly_reviews_mismatch_cnt,
	SUM(CASE WHEN reviews_l30d_c != number_of_reviews_l30d THEN 1 ELSE 0 END) AS reviews_30d_mismatch_cnt,
	SUM(CASE WHEN reviews_ltm_c != number_of_reviews_ltm THEN 1 ELSE 0 END) AS ltm_reviews_mismatch_cnt,
	SUM(CASE WHEN reviews_c != number_of_reviews THEN 1 ELSE 0 END) AS total_reviews_mismatch_cnt,
	SUM(CASE WHEN first_review_c != first_review THEN 1 ELSE 0 END) AS first_review_mismatch_cnt,
	SUM(CASE WHEN last_review_c != last_review THEN 1 ELSE 0 END) AS last_review_mismatch_cnt
FROM
	reviews_double_check
-- The number of reviews and first and last reviews dates match


-- Comparing prices and availability dates between listing_detailed and calendar tables
WITH availability_double_check as (
SELECT
  ld.id AS listing_id,
  (CASE WHEN c.listing_id IS NOT NULL THEN 1 ELSE 0 END) AS listing_in_calendar,
  CAST(REPLACE(REPLACE(REPLACE(REPLACE(c.price, '€',''), '£',''), '$',''), ',', '') AS REAL) AS price_c,
  CAST(REPLACE(REPLACE(REPLACE(REPLACE(ld.price, '€',''), '£',''), '$',''), ',', '') AS REAL) AS price_ld,
  SUM(CASE
        WHEN c.available = 't'
         AND c.date >= ld.last_scraped
         AND c.date <  date(ld.last_scraped, '+365 days')
        THEN 1 ELSE 0 END) AS availability_365_c,
                ld.availability_365,
   SUM(
    CASE 
      WHEN c.available = 't'
       AND c.date >= ld.last_scraped
       AND c.date <= date(ld.last_scraped, 'start of year', '+12 months', '-1 day')
      THEN 1 ELSE 0
    END
  ) AS availability_eoy_c,
  ld.availability_eoy,
   SUM(CASE
        WHEN c.available = 't'
         AND c.date >= ld.last_scraped
         AND c.date <  date(ld.last_scraped, '+90 days')
        THEN 1 ELSE 0 END) AS availability_90_c,              
                ld.availability_90, 
   SUM(CASE
        WHEN c.available = 't'
         AND c.date >= ld.last_scraped
         AND c.date <  date(ld.last_scraped, '+60 days')
        THEN 1 ELSE 0 END) AS availability_60_c,
        ld.availability_60,
  SUM(CASE
        WHEN c.available = 't'
         AND c.date >= ld.last_scraped
         AND c.date <  date(ld.last_scraped, '+30 days')
        THEN 1 ELSE 0 END) AS availability_30_c,
        ld.availability_30,
        ld.estimated_revenue_l365d,
    CAST(REPLACE(REPLACE(REPLACE(REPLACE(ld.price, '€',''), '£',''), '$',''), ',', '') AS REAL) * ld.estimated_occupancy_l365d AS est_revenue_l365_calc_check
FROM listings_detailed AS ld
LEFT JOIN calendar AS c
  ON c.listing_id = ld.id
GROUP BY 1)
SELECT
	COUNT(listing_id) AS listings_cnt,
	SUM(listing_in_calendar) AS listings_cnt_calendar,
	SUM(CASE WHEN price_c != price_ld THEN 1 ELSE 0 END) AS price_mismatch_cnt,
	SUM(CASE WHEN availability_365 != availability_365_c THEN 1 ELSE 0 END) AS availability_365_mismatch_cnt,
	SUM(CASE WHEN availability_eoy != availability_eoy_c THEN 1 ELSE 0 END) AS availability_eoy_mismatch_cnt,
	SUM(CASE WHEN availability_90 != availability_90_c THEN 1 ELSE 0 END) AS availability_90_mismatch_cnt,
	SUM(CASE WHEN availability_60 != availability_60_c THEN 1 ELSE 0 END) AS availability_60_mismatch_cnt,
	SUM(CASE WHEN availability_30 != availability_30_c THEN 1 ELSE 0 END) AS availability_30_mismatch_cnt,
	SUM(CASE WHEN est_revenue_l365_calc_check != estimated_revenue_l365d THEN 1 ELSE 0 END) est_revenue_calc_check
FROM availability_double_check;
-- For 5241 listings the price in the listings_detailed doesn't match with the one in the calendar
-- There are 9 listings which are not included in the calendar
-- There is mismatch in the 30 Days availability for 4 listings
-- There is mismatch in the 60 Days availability for 6 listings
-- There is mismatch in the 90 Days availability for 6 listings
-- There is mismatch in the EOY availability for 7 listings
-- There is mismatch in the 365 Days availability for 7 listings
-- There are 0 listings for which multiplying the estimated occpancy for the past 365 days times the price is not equal to the estimated revenue for the last 365 days.





-- ==========================================================
-- DATA TRANSFORMATIONS FOR ANALYSIS
-- ==========================================================


--- Create view with listings prices and estimated revenue - cleaning prices and populating missing prices and estimated revenue for the last 365 days
CREATE VIEW v_listings_est_prices_and_revenue AS
WITH
-- 1) Precompute date periods per listing (do this once) which will be needed later in the calculation.
periods AS (
  SELECT
    id AS listing_id,
    last_scraped,
    date(last_scraped, '+30 days')  AS end_30,
    date(last_scraped, '+60 days')  AS end_60,
    date(last_scraped, '+90 days')  AS end_90,
    date(last_scraped, '+365 days') AS end_365,
    date(last_scraped, 'start of year', '+12 months', '-1 day') AS eoy_date
  FROM listings_detailed
),
-- 2) Calculating availability (forward-looking) + calendar median price over next 365 days
calendar_availability_and_prices AS (
	SELECT
		c.listing_id,
		--Cleaning calendar price
		MEDIAN(CAST(REPLACE(REPLACE(REPLACE(REPLACE(c.price, '€', ''), '£', ''), '$', ''), ',', '') AS REAL)) AS price_num_calendar,
		COALESCE(SUM(CASE WHEN c.available = 't' AND c.date <= p.end_30 THEN 1 END),0) AS availability_30d,
		COALESCE(SUM(CASE WHEN c.available = 't' AND c.date <= p.end_60 THEN 1 END),0) AS availability_60d,
		COALESCE(SUM(CASE WHEN c.available = 't' AND c.date <= p.end_90 THEN 1 END),0) AS availability_90d,
		COALESCE(SUM(CASE WHEN c.available = 't' AND c.date <= p.end_365 THEN 1 END),0) AS availability_365d,
		COALESCE(SUM(CASE WHEN c.available = 't' AND c.date <= p.eoy_date THEN 1 END),0) AS availability_eoy
	FROM calendar c
	JOIN periods p ON c.listing_id  = p.listing_id
	AND c.date >= p.last_scraped 
	AND c.date <= p.end_365 
	GROUP BY 1
	),
-- 3) Cleaning listing prices
listing_prices AS(
	SELECT
		id AS listing_id,
		neighbourhood_cleansed AS neighbourhood,
		room_type,
		CAST(REPLACE(REPLACE(REPLACE(REPLACE(price, '€', ''), '£', ''), '$', ''), ',', '') AS REAL) AS price_num_listing,
		estimated_occupancy_l365d ,
		estimated_revenue_l365d  
	FROM listings_detailed
	),
-- 4) Calculating the change in price ratio per listing
price_change_ratio AS (
	SELECT
		lp.listing_id ,
		lp.neighbourhood,
		lp.room_type,
		lp.price_num_listing,
		cap.price_num_calendar,
		ROUND(cap.price_num_calendar  / lp.price_num_listing,2) AS price_change_ratio
	FROM listing_prices lp
	JOIN calendar_availability_and_prices cap ON lp.listing_id = cap.listing_id
	WHERE lp.price_num_listing IS NOT NULL AND lp.price_num_listing  > 0
		AND cap.price_num_calendar  IS NOT NULL AND cap.price_num_calendar > 0
	),
-- 5) Segment median of the ratio (by neighbourhood and room_type)
median_price_change_ratio AS (
	SELECT
		neighbourhood,
		room_type ,
		MEDIAN(price_change_ratio) AS median_price_change_ratio
	FROM price_change_ratio
	GROUP BY 1,2
	),
-- 6) Populating the missing prices based on the median_price_change_ration; 
--    old_price = new_price / median_price_change_ratio, 
--	  i.e. price = price in the calendar / median_price_change_ration
missing_prices AS (
	SELECT
		ld.id,
		ld.neighbourhood_cleansed AS neighbourhood,
		ld.room_type,
		cap.price_num_calendar AS new_price,
		ROUND(cap.price_num_calendar / mpr.median_price_change_ratio,0) AS price
	FROM listings_detailed ld
	JOIN calendar_availability_and_prices cap ON ld.id = cap.listing_id 
	JOIN median_price_change_ratio mpr ON ld.neighbourhood_cleansed = mpr.neighbourhood 
	AND ld.room_type  = mpr.room_type 
	WHERE ld.price IS NULL
	)
	SELECT
		lp.listing_id,
		COALESCE(lp.price_num_listing, mp.price) AS old_price,
		COALESCE(mp.new_price, cap.price_num_calendar) AS new_price,
		lp.estimated_occupancy_l365d,
		COALESCE(lp.estimated_revenue_l365d , mp.price * lp.estimated_occupancy_l365d ) AS estimated_revenue_l365d 
	FROM listing_prices lp
	LEFT JOIN missing_prices mp ON lp.listing_id = mp.id
	LEFT JOIN calendar_availability_and_prices cap ON cap.listing_id = lp.listing_id 
	WHERE lp.estimated_occupancy_l365d > 0;
	



-- Calculating listings' bookings seasonality (coefficient of variation)
CREATE VIEW v_listings_seasonality AS 
WITH monthly_bookings AS (
SELECT 
    listing_id,
    strftime('%Y-%m', date) AS month,
    SUM(CASE WHEN available = 'f' THEN 1 ELSE 0 END) AS booked_nights,
    COUNT(date) AS total_days,
    ROUND(SUM(CASE WHEN available = 'f' THEN 1 ELSE 0 END) * 1.0 / COUNT(date) * 1.0,2) AS monthly_occupancy_rate
FROM calendar c
GROUP BY listing_id,strftime('%Y-%m', date)
),
monthly_bookings_stats AS (
SELECT
	listing_id ,
	ROUND(AVG(monthly_occupancy_rate ),2) AS monthly_occpancy_rate_mean,
	ROUND(sqrt(AVG(monthly_occupancy_rate * monthly_occupancy_rate) - AVG(monthly_occupancy_rate)*AVG(monthly_occupancy_rate)),2) AS monthly_occupancy_rate_std
FROM monthly_bookings
GROUP BY 1
)
SELECT
	*,
	ROUND(monthly_occupancy_rate_std  / monthly_occpancy_rate_mean,2) AS occupation_rate_cv 
FROM monthly_bookings_stats;


--- Creating a view with aggregated infromations for listings review	
CREATE VIEW v_reviews_aggr AS 
SELECT
	ld.id AS listing_id,
	ld.review_scores_rating ,
	ld.review_scores_accuracy ,
	ld.review_scores_cleanliness ,
	ld.review_scores_communication ,
	ld.review_scores_location ,
	ld.review_scores_value ,
	ld.review_scores_checkin ,
	SUM(CASE
        WHEN DATE(r.date) <= '2024-12-31'
        AND DATE(r.date) >= '2024-01-01'
        THEN 1 ELSE 0 END) AS nb_reviews_ly,
	SUM(CASE
        WHEN DATE(r.date) >= DATE(ld.last_scraped, '-365 days')
        THEN 1 ELSE 0 END) AS nb_reviews_l365d,
	SUM(CASE
        WHEN DATE(r.date) >= DATE(ld.last_scraped, '-30 days')
        THEN 1 ELSE 0 END) AS nb_reviews_l30d,
	SUM(CASE
        WHEN DATE(r.date) >= DATE(ld.last_scraped, '-12 months')
        THEN 1 ELSE 0 END) AS nb_reviews_ltm,
	COUNT(r.listing_id) AS nb_reviews_total,
	MIN(DATE(r.date)) AS first_review_date,
	MAX(DATE(r.date)) AS last_review_date
FROM
	listings_detailed AS ld
JOIN reviews_detailed AS r
  ON
	r.listing_id = ld.id
GROUP BY 1,2,3,4,5,6,7,8;

--- Creating a view with host information
CREATE VIEW v_hosts_detailed AS 
SELECT
	host_id,
	host_identity_verified,
	ld.host_has_profile_pic,
	ld.host_is_superhost,
	ld.host_since ,
	ld.host_location,
	ld.host_neighbourhood ,
	-- Cleaning host response and acceptence rates
	ROUND(CAST(REPLACE(host_response_rate, '%', '') AS REAL)/100,2) AS host_response_rate,
	ROUND(CAST(REPLACE(host_acceptance_rate, '%', '') AS REAL)/100,2) AS host_acceptance_rate,
	-- Calculating the number of listings per room as the number in the specialised fields in 
	-- listings_detailed table are not accurate
	COUNT(CASE WHEN room_type = 'Private room' THEN id END) AS host_listings_private_rooms,
	COUNT(CASE WHEN room_type = 'Shared room' THEN id END) AS host_listings_shared_rooms,
	COUNT(CASE WHEN room_type = 'Hotel room' THEN id END) AS host_listings_hotel_room,
	COUNT(CASE WHEN room_type = 'Entire home/apt' THEN id END) AS host_listings_entire_homes,
	COUNT(id) AS host_total_listings_count 
FROM listings_detailed ld 
GROUP BY 1,2,3,4,5,6,7,8,9;



CREATE VIEW v_m_listings AS
SELECT
	ld.id AS listing_id,
	ld.neighbourhood_cleansed  AS neighbourhood,
	ld.room_type ,
	ld.accommodates ,
	ld.beds,
	COALESCE(ld.bathrooms , CAST(substr(bathrooms_text, 1, instr(bathrooms_text, ' ') - 1) AS REAL) ) AS bathrooms_num,
	ls.occupation_rate_cv,
	ls.monthly_occpancy_rate_mean,
	ld.estimated_occupancy_l365d ,
	lepr.estimated_occupancy_l365d ,
	lepr.estimated_revenue_l365d ,
	lepr.new_price ,
	lepr.old_price ,
	ld.license,
	ra.review_scores_rating ,
	ra.review_scores_accuracy ,
	ra.review_scores_checkin ,
	ra.review_scores_cleanliness ,
	ra.review_scores_communication 	,
	ra.review_scores_location ,
	ra.review_scores_value ,
	ra.nb_reviews_l365d 
FROM listings_detailed ld 
JOIN v_listings_seasonality ls ON ld.id = ls.listing_id 
JOIN v_listings_est_prices_and_revenue lepr ON ld.id = lepr.listing_id 
JOIN v_reviews_aggr ra ON ra.listing_id  = ld.id
WHERE ld.estimated_occupancy_l365d > 0 
AND ld.estimated_occupancy_l365d IS NOT NULL;


-- Creating a view with extracted amenities for each listing and assigning a group to the amenities
CREATE VIEW v_listings_amenities AS
WITH amenities AS (
SELECT
    ldc.id AS listing_id, 
    json_each.value AS amenity
FROM listings_detailed AS ldc,
     json_each(ldc.amenities)
)
SELECT 
	la.amenity ,
	CASE
		WHEN LOWER(la.amenity) LIKE LOWER('%tv%') THEN 'TV'
		WHEN LOWER(la.amenity) LIKE LOWER('%fridge%') OR LOWER(amenity) LIKE LOWER('%refrigerator%')  THEN 'fridge'
		WHEN LOWER(la.amenity) LIKE LOWER('%kitchen%') THEN 'kitchen'
		WHEN LOWER(la.amenity) LIKE LOWER('%coffe machine%') OR LOWER(la.amenity) LIKE LOWER('%coffee%') THEN 'coffee products'
		WHEN LOWER(la.amenity) LIKE LOWER('%heat%') THEN 'heating'
		WHEN LOWER(la.amenity) LIKE LOWER('%dishwasher%') THEN 'dishwasher'
		WHEN LOWER(la.amenity) LIKE LOWER('wash%') THEN 'washing machine'
		WHEN LOWER(la.amenity) LIKE LOWER('%air conditioning%') OR LOWER(amenity) LIKE LOWER('ac%') THEN 'air conditioning'
		WHEN LOWER(la.amenity) LIKE LOWER('%parking%') THEN 'parking'
		WHEN LOWER(la.amenity) LIKE LOWER('%alarm%') THEN 'alarm'
		WHEN LOWER(la.amenity) LIKE LOWER('%wifi%') OR LOWER(amenity) LIKE LOWER('%internet%') THEN 'air conditioning'
		WHEN LOWER(la.amenity) LIKE LOWER('%linen%') OR LOWER(amenity) LIKE LOWER('%bed sheet%') 
		OR LOWER(la.amenity) LIKE LOWER('%soap%') OR LOWER(la.amenity) LIKE LOWER('%towel%') OR LOWER(la.amenity) LIKE LOWER('%toilet paper%')
		OR LOWER(la.amenity) LIKE LOWER('%essentials%') OR LOWER(la.amenity) LIKE LOWER('%shampoo%') OR LOWER(la.amenity) LIKE LOWER('%shower gel%') THEN 'essentials'
		WHEN LOWER(la.amenity) LIKE LOWER('%dishes%') OR LOWER(amenity) LIKE LOWER('%plates%') OR LOWER(amenity) LIKE LOWER('%cooking basics%')
		OR LOWER(la.amenity) LIKE LOWER('%plates%') THEN 'kitchen essentials'
		WHEN LOWER(la.amenity) LIKE LOWER('%hot water%') THEN 'hot water'
		WHEN LOWER(la.amenity) LIKE LOWER('%hanger%') THEN 'hangers'
		WHEN LOWER(la.amenity) LIKE LOWER('%iron%') THEN 'iron'
		WHEN LOWER(la.amenity) LIKE LOWER('%microwave%') THEN 'microwave'
		WHEN LOWER(la.amenity) LIKE LOWER('%balcony%') THEN 'balcony'
		WHEN LOWER(la.amenity) LIKE LOWER('%book%') OR LOWER(la.amenity) LIKE LOWER('%reading%') THEN 'reading materials'
		WHEN LOWER(la.amenity) LIKE LOWER('%stove%') OR LOWER(la.amenity) LIKE LOWER('%oven%') THEN 'stove/oven'
		WHEN LOWER(la.amenity) LIKE LOWER('%wardrobe%') OR LOWER(la.amenity) LIKE LOWER('%storage%') THEN 'storage'
		WHEN LOWER(la.amenity) LIKE LOWER('%self check%') OR LOWER(la.amenity) LIKE LOWER('%lockbox%') OR LOWER(la.amenity) LIKE LOWER('%smart lock%')
		THEN 'self check in'
	ELSE la.amenity  
	END AS amenity_group,
	listing_id
FROM amenities la;

drop view listings_amenities;
