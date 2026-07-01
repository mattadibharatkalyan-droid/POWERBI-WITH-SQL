# Accounts Receivable & Payable Analytics with SQL and Power BI

Portfolio project for **Bharat Kalyan Mattadi**, based on accounting and finance experience in accounts payable/receivable, invoice processing, reconciliation, aging analysis, and financial reporting.

## Project Objective

Build an end-to-end finance analytics solution that tracks invoices, payments, vendor/client balances, aging buckets, overdue exposure, and reconciliation exceptions using SQL and Power BI.

## Business Questions

- What is the current outstanding receivable and payable balance?
- Which customers and vendors have the highest overdue balances?
- How much cash was collected or paid by month?
- Which invoices are at risk based on aging buckets?
- Where do payment records not reconcile with invoice balances?

## Tools Used

- SQL Server for data modeling, loading, and analysis queries
- Power BI for dashboards, KPI cards, slicers, and trend analysis
- DAX for finance measures and aging calculations

## Repository Structure

```text
data/
  customers.csv
  vendors.csv
  invoices.csv
  payments.csv
sql/
  01_schema.sql
  02_sample_data.sql
  03_analysis_queries.sql
powerbi/
  dax_measures.md
  dashboard_design.md
```

## How to Use

1. Create a SQL Server database named `FinanceAnalytics`.
2. Run `sql/01_schema.sql`.
3. Run `sql/02_sample_data.sql`.
4. Run `sql/03_analysis_queries.sql` to validate the outputs.
5. In Power BI, connect to SQL Server or import the CSV files from `data/`.
6. Create the model relationships and measures listed in `powerbi/dax_measures.md`.
7. Build the report using `powerbi/dashboard_design.md`.

## Suggested Dashboard Pages

1. **Finance Overview**: total invoiced, total paid, outstanding balance, overdue amount.
2. **AR Aging**: customer receivable aging by current, 1-30, 31-60, 61-90, and 90+ days.
3. **AP Aging**: vendor payable aging and payment priority.
4. **Reconciliation**: invoice balance exceptions and unmatched payments.

## Resume Alignment

This project demonstrates practical experience in:

- Accounts payable and receivable reporting
- Invoice verification and payment tracking
- Bank, ledger, and invoice reconciliation
- Aging analysis reports
- Management reporting with SQL and Power BI

