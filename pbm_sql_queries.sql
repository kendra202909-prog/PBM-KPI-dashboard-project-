CREATE TABLE pbm_claims_dataset (
    claim_id VARCHAR(20),
    member_id VARCHAR(20),
    claim_date DATE,
    month VARCHAR(20),
    drug_name VARCHAR(100),
    drug_cost DECIMAL(10,2),
    drug_type VARCHAR(20),
    specialty_flag VARCHAR(30),
    pa_status VARCHAR(30),
    pharmacy_type VARCHAR(30),
    days_supply INT
);

SELECT *
FROM pbm_claims_dataset
LIMIT 10;

SELECT COUNT(*) AS total_rows
FROM pbm_claims_dataset;

SELECT COUNT(*) AS total_claims
FROM pbm_claims_dataset;

SELECT 
    ROUND(SUM(drug_cost), 2) AS total_drug_spend
FROM pbm_claims_dataset;

SELECT 
    ROUND(AVG(drug_cost), 2) AS average_claim_cost
FROM pbm_claims_dataset;

SELECT 
    COUNT(DISTINCT member_id) AS member_count
FROM pbm_claims_dataset;

SELECT 
    ROUND(
        SUM(drug_cost) / 
        (COUNT(DISTINCT member_id) * COUNT(DISTINCT month)),
        2
    ) AS pmpm
FROM pbm_claims_dataset;

DESCRIBE pbm_claims_dataset;

SELECT 
    ROUND(
        SUM(drug_cost) / 
        (
            COUNT(DISTINCT member_id) * 
            COUNT(DISTINCT DATE_FORMAT(claim_date, '%Y-%m'))
        ),
        2
    ) AS pmpm
FROM pbm_claims_dataset;

ALTER TABLE pbm_claims_dataset
ADD COLUMN claim_month VARCHAR(7);

UPDATE pbm_claims_dataset
SET claim_month = DATE_FORMAT(claim_date, '%Y-%m');

SELECT 
    ROUND(
        SUM(drug_cost) / 
        (
            COUNT(DISTINCT member_id) * 
            COUNT(DISTINCT DATE_FORMAT(claim_date, '%Y-%m'))
        ),
        2
    ) AS pmpm
    
    SET SQL_SAFE_UPDATES = 0;
    
    UPDATE pbm_claims_dataset
SET claim_month = DATE_FORMAT(claim_date, '%Y-%m')
WHERE claim_date IS NOT NULL;

SET SQL_SAFE_UPDATES = 0;

UPDATE pbm_claims_dataset
SET claim_month = DATE_FORMAT(claim_date, '%Y-%m')
WHERE claim_date IS NOT NULL;

SET SQL_SAFE_UPDATES = 0;

UPDATE pbm_claims_dataset
SET claim_month = DATE_FORMAT(
    STR_TO_DATE(claim_date, '%c/%e/%Y'),
    '%Y-%m'
)
WHERE claim_date IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;

SELECT claim_date, claim_month
FROM pbm_claims_dataset
LIMIT 10;

ALTER TABLE pbm_claims_dataset
ADD COLUMN claim_month VARCHAR(7);

SET SQL_SAFE_UPDATES = 0;

UPDATE pbm_claims_dataset
SET claim_month = DATE_FORMAT(
    STR_TO_DATE(claim_date, '%c/%e/%Y'),
    '%Y-%m'
)
WHERE claim_date IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;

SELECT claim_date, claim_month
FROM pbm_claims_dataset
LIMIT 10;

SELECT
    claim_date,
    STR_TO_DATE(TRIM(claim_date), '%c/%e/%Y') AS converted_date,
    DATE_FORMAT(STR_TO_DATE(TRIM(claim_date), '%c/%e/%Y'), '%Y-%m') AS test_claim_month
FROM pbm_claims_dataset
LIMIT 10;

SET SQL_SAFE_UPDATES = 0;

UPDATE pbm_claims_dataset
SET claim_month = DATE_FORMAT(
    STR_TO_DATE(TRIM(claim_date), '%c/%e/%Y'),
    '%Y-%m'
)
WHERE claim_date IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;

SELECT claim_date, claim_month
FROM pbm_claims_dataset
LIMIT 10;

SET SQL_SAFE_UPDATES = 0;

UPDATE pbm_claims_dataset
SET claim_month = DATE_FORMAT(
    STR_TO_DATE(claim_date, '%c/%e/%Y'),
    '%Y-%m'
)
WHERE claim_date IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;

SELECT claim_date, claim_month
FROM pbm_claims_dataset
LIMIT 10;

SELECT 
    ROUND(
        SUM(drug_cost) / 
        (
            COUNT(DISTINCT member_id) * 
            COUNT(DISTINCT claim_month)
        ),
        2
    ) AS pmpm
FROM pbm_claims_dataset;

SET SQL_SAFE_UPDATES = 0;

UPDATE pbm_claims_dataset
SET claim_month = DATE_FORMAT(
    STR_TO_DATE(TRIM(claim_date), '%c/%e/%Y'),
    '%Y-%m'
)
WHERE claim_date IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;

SELECT claim_date, claim_month
FROM pbm_claims_dataset
LIMIT 10;

SELECT
    claim_date,
    CONCAT(
        SUBSTRING_INDEX(TRIM(claim_date), '/', -1),
        '-',
        LPAD(SUBSTRING_INDEX(TRIM(claim_date), '/', 1), 2, '0')
    ) AS test_claim_month
FROM pbm_claims_dataset
LIMIT 10;

SET SQL_SAFE_UPDATES = 0;

UPDATE pbm_claims_dataset
SET claim_month = CONCAT(
    SUBSTRING_INDEX(TRIM(claim_date), '/', -1),
    '-',
    LPAD(SUBSTRING_INDEX(TRIM(claim_date), '/', 1), 2, '0')
)
WHERE claim_date IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;

SELECT claim_date, claim_month
FROM pbm_claims_dataset
LIMIT 10;

SELECT 
    ROUND(
        SUM(drug_cost) / 
        (
            COUNT(DISTINCT member_id) * 
            COUNT(DISTINCT CONCAT(
                SUBSTRING_INDEX(TRIM(claim_date), '/', -1),
                '-',
                LPAD(SUBSTRING_INDEX(TRIM(claim_date), '/', 1), 2, '0')
            ))
        ),
        2
    ) AS pmpm
FROM pbm_claims_dataset;

SELECT
    claim_date,
    CONCAT(
        SUBSTRING_INDEX(TRIM(claim_date), '/', -1),
        '-',
        LPAD(SUBSTRING_INDEX(TRIM(claim_date), '/', 1), 2, '0')
    ) AS test_claim_month
FROM pbm_claims_dataset
LIMIT 10;

SET SQL_SAFE_UPDATES = 0;

UPDATE pbm_claims_dataset
SET claim_month = CONCAT(
    SUBSTRING_INDEX(TRIM(claim_date), '/', -1),
    '-',
    LPAD(SUBSTRING_INDEX(TRIM(claim_date), '/', 1), 2, '0')
)
WHERE claim_month IS NULL;

COMMIT;

SET SQL_SAFE_UPDATES = 1;

SELECT claim_date, claim_month
FROM pbm_claims_dataset
LIMIT 10;

SELECT 
    ROUND(
        SUM(drug_cost) / 
        (
            COUNT(DISTINCT member_id) * 
            COUNT(DISTINCT CONCAT(
                SUBSTRING_INDEX(TRIM(claim_date), '/', -1),
                '-',
                LPAD(SUBSTRING_INDEX(TRIM(claim_date), '/', 1), 2, '0')
            ))
        ),
        2
    ) AS pmpm
FROM pbm_claims_dataset;


SELECT
    SUM(CASE WHEN drug_type = 'Generic' THEN 1 ELSE 0 END) AS generic_claims,
    COUNT(*) AS total_claims,
    ROUND(
        SUM(CASE WHEN drug_type = 'Generic' THEN 1 ELSE 0 END) / COUNT(*) * 100,
        2
    ) AS generic_dispensing_rate
FROM pbm_claims_dataset;


SELECT
    SUM(CASE WHEN pa_status = 'Approved' THEN 1 ELSE 0 END) AS approved_pas,
    SUM(CASE WHEN pa_status = 'Denied' THEN 1 ELSE 0 END) AS denied_pas,
    ROUND(
        SUM(CASE WHEN pa_status = 'Approved' THEN 1 ELSE 0 END) /
        SUM(CASE WHEN pa_status IN ('Approved', 'Denied') THEN 1 ELSE 0 END) * 100,
        2
    ) AS pa_approval_rate,
    ROUND(
        SUM(CASE WHEN pa_status = 'Denied' THEN 1 ELSE 0 END) /
        SUM(CASE WHEN pa_status IN ('Approved', 'Denied') THEN 1 ELSE 0 END) * 100,
        2
    ) AS pa_denial_rate
FROM pbm_claims_dataset;

SELECT
    ROUND(
        SUM(CASE WHEN specialty_flag = 'Specialty' THEN drug_cost ELSE 0 END),
        2
    ) AS specialty_drug_spend,
    ROUND(
        SUM(CASE WHEN specialty_flag = 'Specialty' THEN drug_cost ELSE 0 END) /
        SUM(drug_cost) * 100,
        2
    ) AS specialty_spend_percent
FROM pbm_claims_dataset;

SELECT
    drug_cost,
    ROUND(SUM(drug_cost), 2) AS monthly_drug_spend
FROM pbm_claims_dataset
GROUP BY drug_cost
ORDER BY MIN(claim_date);

SELECT
    drug_type,
    COUNT(*) AS claim_count
FROM pbm_claims_dataset
GROUP BY drug_type
ORDER BY claim_count DESC;

SELECT
    specialty_flag,
    COUNT(*) AS claim_count,
    ROUND(SUM(drug_cost), 2) AS total_drug_spend
FROM pbm_claims_dataset
GROUP BY specialty_flag
ORDER BY total_drug_spend DESC;

SELECT
    pa_status,
    COUNT(*) AS claim_count
FROM pbm_claims_dataset
GROUP BY pa_status
ORDER BY claim_count DESC;

SELECT
    member_id,
    claim_date,
    drug_name,
    drug_cost,
    drug_type,
    specialty_flag,
    pa_status,
    pharmacy_type,
    days_supply
FROM pbm_claims_dataset
WHERE drug_cost >= 1000
ORDER BY drug_cost DESC;

SELECT
    CASE
        WHEN drug_cost >= 1000 THEN 'High Cost'
        ELSE 'Low Cost'
    END AS cost_category,
    COUNT(*) AS claim_count,
    ROUND(SUM(drug_cost), 2) AS total_drug_spend
FROM pbm_claims_dataset
GROUP BY cost_category
ORDER BY total_drug_spend DESC;