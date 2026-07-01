# Power BI Dashboard Design

## Data Model

Relationships:

- `Customers[CustomerID]` to `Invoices[CustomerID]`
- `Vendors[VendorID]` to `Invoices[VendorID]`
- `Invoices[InvoiceID]` to `Payments[InvoiceID]`

Use single-direction filtering from master tables to transaction tables.

## Page 1: Finance Overview

Visuals:

- KPI card: Gross Amount
- KPI card: Paid Amount
- KPI card: Outstanding Balance
- KPI card: Overdue Balance
- Clustered column chart: Cash Collected vs Cash Paid by month
- Donut chart: Outstanding Balance by PartyType
- Table: invoice number, party name, due date, gross amount, paid amount, balance

Slicers:

- PartyType
- Status
- InvoiceDate

## Page 2: AR Aging

Visuals:

- Bar chart: AR Outstanding by CustomerName
- Matrix: CustomerName by Aging Bucket
- Table: overdue customer invoices with balance and days past due

## Page 3: AP Aging

Visuals:

- Bar chart: AP Outstanding by VendorName
- Matrix: VendorName by Aging Bucket
- Table: vendor invoices due for payment

## Page 4: Reconciliation

Visuals:

- Table: invoices where balance is not zero but status is marked Paid
- Table: payments by bank reference
- KPI card: number of partially paid invoices
- KPI card: total unreconciled balance

## Suggested Theme

Use a professional finance dashboard style:

- Background: white or light gray
- Accent colors: blue for receivables, amber for payables, red for overdue
- Keep KPI cards at the top and transaction tables below for audit review

