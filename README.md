# Procurement Analytics

A procurement and supply chain analytics project built with **SQL Server** and **Power BI** to explore supplier delivery performance, purchase order status, approval lead times, and operational improvement opportunities.

## Project Overview

This project analyzes a synthetic dataset of **15,000 purchase orders** across multiple suppliers, materials, buyers, and plants. The goal is to turn purchasing data into practical insights that can support supplier monitoring and process improvement.

The work includes data validation, SQL analysis, KPI development, and Power BI reporting.

## Tools & Technologies

- **SQL Server** — data exploration, validation, transformation, views, and analytical queries.
- **Power BI** — KPI reporting and interactive dashboard development.
- **Excel** — initial data inspection and validation.
- **GitHub** — version control and project documentation.

## Project Structure

```text
Procurement-Analytics/
├── data/
│   └── raw/                 # Source CSV files
├── documentation/           # Dataset and project notes
├── images/                  # Dashboard screenshots
├── power-bi/
│   └── proje.pbix           # Power BI report
└── sql/
    ├── ProcurementCI_Schema.sql
    └── README.md
```

## Analysis Scope

- Purchase order value and data consistency checks.
- Supplier delivery performance and delay patterns.
- Plant-level delivery performance comparisons.
- Purchase order status and outstanding order monitoring.
- Approval lead-time analysis.
- Goods receipt and rejected quantity analysis.

## Selected Findings

The following findings are based on the current dataset and the KPI definitions used in the analysis:

- The dataset contains **15,000 purchase orders**.
- Across closed purchase orders, **28.98%** were received on or before the supplier-confirmed delivery date.
- Only **9.83%** of closed purchase orders were received on or before the originally requested delivery date.
- **Supplier F (S006)** showed 0% adherence to confirmed delivery dates across all five plants, making it a priority for further supplier performance review.
- **Singapore (P03)** had 12.30% confirmed-date adherence and an average approval time of 4.52 days, compared with approximately one day at the other plants. This is a signal for further process investigation, not proof that approval time caused the delivery delays.
- Packaging had the highest rejected-quantity share among material categories at approximately 2.30%.

## KPI Definitions

To avoid mixing different delivery measures:

- **Confirmed-date adherence:** percentage of closed purchase orders delivered on or before the confirmed delivery date.
- **Requested-date on-time rate:** percentage of closed purchase orders delivered on or before the requested delivery date.
- **Average delay vs. confirmed date:** average number of days between the actual and confirmed delivery dates for late deliveries, as defined in the analysis.

These measures are not interchangeable. The requested-date measure is stricter when suppliers confirm dates later than the original request.

## SQL Components

The SQL Server database includes seven tables:

- `purchase_orders`
- `supplier_master`
- `material_master`
- `plant_master`
- `buyer_master`
- `goods_receipts`
- `calendar`

The schema script also includes two analytical views:

- `vw_Procurement_PO_KPI`
- `vw_Procurement_Approval`

See [the SQL folder](sql/README.md) for details.

## Power BI Dashboard

The Power BI report and selected screenshots are included in this repository.

### Dashboard Overview

![Power BI dashboard overview](images/power-bi.png)

![Additional dashboard view](images/power-bi-2.png)

### Supplier Analysis

![Supplier analysis view 1](images/supplier-1.png)

![Supplier analysis view 2](images/supplier-2.png)

Open the report from [power-bi/proje.pbix](power-bi/proje.pbix).

## Notes

- The dataset is synthetic and does not represent the confidential data of a real company.
- Findings describe patterns in this dataset; they should be treated as investigation points rather than proven root causes.
- The Power BI report is provided as a project artifact. The source data and SQL scripts are included to make the analysis easier to review and reproduce.
