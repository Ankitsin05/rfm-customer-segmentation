USE oretail;

WITH params AS (
    SELECT DATE_ADD(DATE(MAX(invoice_dt)), INTERVAL 1 DAY) AS snapshot_date
    FROM clean_transactions
),
rfm_base AS (
    SELECT
        t.customer_id,
        DATEDIFF(p.snapshot_date, MAX(DATE(t.invoice_dt))) AS recency_days,
        COUNT(DISTINCT t.invoice_no) AS frequency,
        ROUND(SUM(t.line_total), 2) AS monetary
    FROM clean_transactions t
    CROSS JOIN params p
    GROUP BY t.customer_id, p.snapshot_date
),
rfm_scored AS (
    SELECT
        customer_id,
        recency_days,
        frequency,
        monetary,
        NTILE(5) OVER (ORDER BY recency_days DESC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
    FROM rfm_base
),
rfm_segmented AS (
    SELECT
        *,
        CONCAT(r_score, f_score, m_score) AS rfm_cell,
        CASE
            WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4 THEN 'Champions'
            WHEN r_score >= 3 AND f_score >= 3 THEN 'Loyal Customers'
            WHEN r_score >= 4 AND f_score <= 2 THEN 'New / Promising'
            WHEN r_score <= 2 AND f_score >= 3 THEN 'At Risk'
            WHEN r_score <= 2 AND f_score <= 2 AND m_score >= 3 THEN 'Cant Lose Them'
            ELSE 'Hibernating / Low Value'
        END AS segment
    FROM rfm_scored
)
SELECT
    segment,
    COUNT(*) AS customer_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS pct_customers,
    ROUND(AVG(recency_days), 1) AS avg_recency,
    ROUND(AVG(frequency), 1) AS avg_frequency,
    ROUND(SUM(monetary), 2) AS total_revenue
FROM rfm_segmented
GROUP BY segment
ORDER BY total_revenue DESC;