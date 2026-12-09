# Dataset Overview

## Project data

This project uses a synthetic procurement and supply chain dataset for portfolio and learning purposes. It does not represent actual company performance.

The raw data is organized into CSV files in `data/raw/`:

- `purchase_orders.csv`
- `goods_receipts.csv`
- `supplier_master.csv`
- `material_master.csv`
- `plant_master.csv`
- `buyer_master.csv`
- `calendar.csv`
- `kpi_ready_purchase_orders.csv`

## Intended analysis

The dataset supports analysis of supplier performance, delivery delays, purchase order status, approval lead times, receipt quantities, rejection rates, and process bottlenecks.

## Embedded patterns

The dataset was designed with several patterns to discover during analysis:

- Supplier C has longer confirmation times.
- Supplier F has longer delivery delays.
- Plant P03 has longer approval times.
- Some materials have higher rejection rates.

These are simulated patterns, not actual business results.
