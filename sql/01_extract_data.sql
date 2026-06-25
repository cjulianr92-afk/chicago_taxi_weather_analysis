-- Query 1: Count trips by taxi company
SELECT  
    c.company_name,
    COUNT (t.trip_id) AS trips_amount
FROM cabs AS c
INNER JOIN trips AS t 
ON c.cab_id = t.cab_id
WHERE DATE(t.start_ts) IN ('2017-11-15', '2017-11-16')
GROUP BY c.company_name
ORDER BY trips_amount DESC;

-- Query 2: Count trips for Yellow or Blue taxi companies
SELECT 
    c.company_name,
    COUNT (t.trip_id) AS trips_amount
FROM cabs AS c
INNER JOIN trips AS t 
ON c.cab_id = t.cab_id
WHERE 
    (c.company_name LIKE '%Yellow%' OR c.company_name LIKE '%Blue%') AND DATE(t.start_ts) BETWEEN '2017-11-01' AND '2017-11-07'
GROUP BY c.company_name;

-- Query 3: Group popular taxicompanies and the rest as Other
SELECT 
    CASE 
        WHEN c.company_name = 'Flash Cab' THEN 'Flash Cab'
        WHEN c.company_name = 'Taxi Affiliation Services' THEN 'Taxi Affiliation Services'
        ELSE 'Other'
    END AS company,
    COUNT(t.trip_id) AS trips_amount
FROM cabs AS c
INNER JOIN trips AS t 
    ON c.cab_id = t.cab_id
WHERE CAST (t.start_ts AS date) BETWEEN '2017-11-01' AND '2017-11-07'
GROUP BY company
ORDER BY trips_amount DESC;

-- Query 4: Get the neighborhood IDs for Loop and O'Hare
SELECT 
    neighborhood_id,
    name
FROM neighborhoods
WHERE name IN ('O''Hare', 'Loop');

-- Query 5: Classify weather conditions
SELECT 
    ts,
    CASE 
        WHEN description LIKE '%rain%' OR description LIKE '%storm%'
        THEN 'Bad'
        ELSE 'Good'
    END AS weather_conditions
FROM weather_records;

-- Query 6: Loop to O'Hare trips whit weather conditions
SELECT 
    t.start_ts,
    CASE 
        WHEN w.description LIKE '%rain%' OR w.description LIKE '%storm%'
        THEN 'Bad'
        ELSE 'Good'
    END AS weather_conditions,
    t.duration_seconds
FROM trips AS t 
INNER JOIN weather_records AS w ON t.start_ts = w.ts 
WHERE t.pickup_location_id = 50 AND t.dropoff_location_id = 63 AND EXTRACT (DOW FROM t.start_ts) = 6
ORDER BY t.trip_id;