# RFM Customer Segmentation (MySQL & Power BI)

End-to-end RFM (Recency, Frequency, Monetary) customer segmentation on the **Online Retail II** dataset using **MySQL** for data cleaning and scoring, and **Power BI** for interactive visual reporting.

## Dashboard Preview

![RFM Dashboard](assets%20dashboard.png)

## Repository Structure

- `01_clean_transactions.sql` — Data cleaning, filtering, and transaction preparation
- `02_rfm_segmentation.sql` — Recency, Frequency, Monetary calculation, `NTILE(5)` scoring, and segment summary query
- `rfm_customers.csv` — Exported segment-level summary used for Power BI reporting
- `rfm_dashboard.pbix` — Power BI report with KPI cards, segment charts, DAX measures, and summary table
- `assets dashboard.png` — Dashboard screenshot

## Key Metrics (Snapshot)

- **Total Customers:** 1,077
- **Total Revenue:** 951,774.09
- **Weighted Avg. Recency:** ~28.6 days
- **Weighted Avg. Frequency:** ~1.75 orders/customer

## Segment Summary

| Segment | Customers | Share (%) | Avg. Recency (Days) | Avg. Frequency | Total Revenue |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Champions | 231 | 21.45 | 11.0 | 3.6 | 592,478.55 |
| Loyal Customers | 366 | 33.98 | 23.6 | 1.4 | 174,242.70 |
| Cant Lose Them | 164 | 15.23 | 41.4 | 1.0 | 99,939.99 |
| Hibernating / Low Value | 268 | 24.88 | 40.6 | 1.0 | 53,422.53 |
| At Risk | 48 | 4.46 | 40.0 | 2.2 | 31,690.32 |

## Business Takeaways

- **Champions:** Highest revenue and lowest recency—prioritise loyalty perks and early access.
- **Loyal Customers:** Largest share of buyers—use bundles and cross-sell nudges to lift order frequency.
- **Cant Lose Them:** High historical spend with 41+ days recency—run targeted win-back offers.
- **At Risk:** Repeat buyers slowing down—send timely re-engagement reminders.
