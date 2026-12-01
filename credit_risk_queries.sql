-- 1. Master View Joining Applications & Bureau Summary
CREATE OR REPLACE VIEW vw_credit_risk_master AS
SELECT 
    a.SK_ID_CURR,
    a.TARGET,
    a.NAME_CONTRACT_TYPE,
    a.CODE_GENDER,
    a.AMT_INCOME_TOTAL,
    a.AMT_CREDIT,
    a.AMT_ANNUITY,
    a.NAME_INCOME_TYPE,
    a.ORGANIZATION_TYPE,
    a.REGION_RATING_CLIENT,
    a.AGE_YEARS,
    a.EMPLOYED_YEARS,
    a.EXT_SOURCE_AVG,
    a.CREDIT_INCOME_RATIO,
    a.ANNUITY_INCOME_RATIO,
    COALESCE(b.PREV_LOAN_COUNT, 0) AS PREV_LOAN_COUNT,
    COALESCE(b.ACTIVE_LOAN_COUNT, 0) AS ACTIVE_LOAN_COUNT,
    COALESCE(b.MAX_OVERDUE_DAYS, 0) AS MAX_OVERDUE_DAYS,
    COALESCE(b.TOTAL_BUREAU_DEBT, 0) AS TOTAL_BUREAU_DEBT
FROM cleaned_applications a
LEFT JOIN cleaned_bureau b ON a.SK_ID_CURR = b.SK_ID_CURR;

-- 2. Baseline Portfolio Risk & Exposure
SELECT 
    COUNT(*) AS total_applications,
    SUM(TARGET) AS total_defaulters,
    ROUND(AVG(TARGET) * 100, 2) AS default_rate_pct,
    ROUND(SUM(AMT_CREDIT) / 1000000000, 2) AS total_exposure_bn
FROM vw_credit_risk_master;

-- 3. Default Rate by External Credit Score Tier
SELECT 
    CASE 
        WHEN EXT_SOURCE_AVG >= 0.70 THEN '1. Low Risk (0.70+)'
        WHEN EXT_SOURCE_AVG >= 0.50 THEN '2. Moderate Risk (0.50-0.69)'
        WHEN EXT_SOURCE_AVG >= 0.30 THEN '3. High Risk (0.30-0.49)'
        ELSE '4. Very High Risk (< 0.30)'
    END AS credit_score_tier,
    COUNT(*) AS applicants,
    ROUND(AVG(TARGET) * 100, 2) AS default_rate_pct
FROM vw_credit_risk_master
GROUP BY credit_score_tier
ORDER BY credit_score_tier;

-- 4. Impact of Past Bureau Overdue Days on Current Default
SELECT 
    CASE 
        WHEN MAX_OVERDUE_DAYS = 0 THEN 'No Overdue (0 Days)'
        WHEN MAX_OVERDUE_DAYS <= 30 THEN 'Minor Delay (1-30 Days)'
        ELSE 'Severe Delinquency (30+ Days)'
    END AS overdue_bucket,
    COUNT(*) AS applicants,
    ROUND(AVG(TARGET) * 100, 2) AS default_rate_pct
FROM vw_credit_risk_master
GROUP BY overdue_bucket
ORDER BY default_rate_pct DESC;

-- 5. Top High-Risk Employment Sectors (Ranking with Window Function)
WITH SectorRisk AS (
    SELECT 
        ORGANIZATION_TYPE,
        COUNT(*) AS total_applicants,
        ROUND(AVG(TARGET) * 100, 2) AS default_rate_pct
    FROM vw_credit_risk_master
    GROUP BY ORGANIZATION_TYPE
    HAVING COUNT(*) >= 500
)
SELECT 
    ORGANIZATION_TYPE,
    total_applicants,
    default_rate_pct,
    DENSE_RANK() OVER (ORDER BY default_rate_pct DESC) AS risk_rank
FROM SectorRisk
LIMIT 10;