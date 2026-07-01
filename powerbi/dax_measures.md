# Power BI DAX Measures

Create these measures in the `Invoices` table after loading the SQL tables or CSV files.

```DAX
Gross Amount = SUMX(Invoices, Invoices[InvoiceAmount] + Invoices[TaxAmount])

Paid Amount = SUM(Payments[PaymentAmount])

Outstanding Balance = [Gross Amount] - [Paid Amount]

AR Outstanding =
CALCULATE(
    [Outstanding Balance],
    Invoices[PartyType] = "Customer"
)

AP Outstanding =
CALCULATE(
    [Outstanding Balance],
    Invoices[PartyType] = "Vendor"
)

Overdue Balance =
CALCULATE(
    [Outstanding Balance],
    FILTER(Invoices, Invoices[DueDate] < TODAY())
)

Collection Rate % =
DIVIDE([Paid Amount], [Gross Amount], 0)

Average Invoice Value =
AVERAGEX(Invoices, Invoices[InvoiceAmount] + Invoices[TaxAmount])

Invoice Count = COUNTROWS(Invoices)
```

Calculated column for aging:

```DAX
Aging Bucket =
VAR BalanceAmount =
    Invoices[InvoiceAmount] + Invoices[TaxAmount]
        - CALCULATE(SUM(Payments[PaymentAmount]))
VAR DaysPastDue = DATEDIFF(Invoices[DueDate], TODAY(), DAY)
RETURN
    SWITCH(
        TRUE(),
        BalanceAmount <= 0, "Paid",
        DaysPastDue <= 0, "Current",
        DaysPastDue <= 30, "1-30 Days",
        DaysPastDue <= 60, "31-60 Days",
        DaysPastDue <= 90, "61-90 Days",
        "90+ Days"
    )
```

