USE FinanceAnalytics;
GO

WITH InvoiceBalances AS (
    SELECT
        i.InvoiceID,
        i.InvoiceNumber,
        i.PartyType,
        COALESCE(c.CustomerName, v.VendorName) AS PartyName,
        i.InvoiceDate,
        i.DueDate,
        i.InvoiceAmount + i.TaxAmount AS GrossAmount,
        COALESCE(SUM(p.PaymentAmount), 0) AS PaidAmount,
        i.InvoiceAmount + i.TaxAmount - COALESCE(SUM(p.PaymentAmount), 0) AS BalanceAmount,
        DATEDIFF(DAY, i.DueDate, CAST(GETDATE() AS DATE)) AS DaysPastDue
    FROM dbo.Invoices i
    LEFT JOIN dbo.Customers c ON i.CustomerID = c.CustomerID
    LEFT JOIN dbo.Vendors v ON i.VendorID = v.VendorID
    LEFT JOIN dbo.Payments p ON i.InvoiceID = p.InvoiceID
    GROUP BY i.InvoiceID, i.InvoiceNumber, i.PartyType, c.CustomerName, v.VendorName,
             i.InvoiceDate, i.DueDate, i.InvoiceAmount, i.TaxAmount
)
SELECT
    *,
    CASE
        WHEN BalanceAmount <= 0 THEN 'Paid'
        WHEN DaysPastDue <= 0 THEN 'Current'
        WHEN DaysPastDue BETWEEN 1 AND 30 THEN '1-30 Days'
        WHEN DaysPastDue BETWEEN 31 AND 60 THEN '31-60 Days'
        WHEN DaysPastDue BETWEEN 61 AND 90 THEN '61-90 Days'
        ELSE '90+ Days'
    END AS AgingBucket
FROM InvoiceBalances
ORDER BY PartyType, DueDate;

SELECT
    PartyType,
    SUM(InvoiceAmount + TaxAmount) AS TotalInvoiced,
    SUM(COALESCE(PaidAmount, 0)) AS TotalPaid,
    SUM(InvoiceAmount + TaxAmount - COALESCE(PaidAmount, 0)) AS OutstandingBalance
FROM (
    SELECT
        i.InvoiceID,
        i.PartyType,
        i.InvoiceAmount,
        i.TaxAmount,
        SUM(p.PaymentAmount) AS PaidAmount
    FROM dbo.Invoices i
    LEFT JOIN dbo.Payments p ON i.InvoiceID = p.InvoiceID
    GROUP BY i.InvoiceID, i.PartyType, i.InvoiceAmount, i.TaxAmount
) x
GROUP BY PartyType;

SELECT
    FORMAT(PaymentDate, 'yyyy-MM') AS PaymentMonth,
    SUM(CASE WHEN i.PartyType = 'Customer' THEN p.PaymentAmount ELSE 0 END) AS CashCollected,
    SUM(CASE WHEN i.PartyType = 'Vendor' THEN p.PaymentAmount ELSE 0 END) AS CashPaid
FROM dbo.Payments p
JOIN dbo.Invoices i ON p.InvoiceID = i.InvoiceID
GROUP BY FORMAT(PaymentDate, 'yyyy-MM')
ORDER BY PaymentMonth;

