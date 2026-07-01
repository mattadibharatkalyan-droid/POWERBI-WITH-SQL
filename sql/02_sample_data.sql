USE FinanceAnalytics;
GO

INSERT INTO dbo.Customers (CustomerID, CustomerName, City, Country, CreditLimit) VALUES
(1, 'Apex Retail Group', 'Bangalore', 'India', 250000.00),
(2, 'Nova Interiors', 'Hyderabad', 'India', 180000.00),
(3, 'BluePeak Services', 'Chennai', 'India', 150000.00),
(4, 'Orbit Consulting', 'Mumbai', 'India', 220000.00);

INSERT INTO dbo.Vendors (VendorID, VendorName, Category, City, Country) VALUES
(1, 'Prime Office Supplies', 'Office Supplies', 'Bangalore', 'India'),
(2, 'Metro Logistics', 'Logistics', 'Hyderabad', 'India'),
(3, 'CloudLedger Systems', 'Software', 'Pune', 'India'),
(4, 'Urban Facility Services', 'Facilities', 'Mumbai', 'India');

INSERT INTO dbo.Invoices
(InvoiceID, InvoiceNumber, PartyType, CustomerID, VendorID, InvoiceDate, DueDate, InvoiceAmount, TaxAmount, Status) VALUES
(101, 'AR-2026-001', 'Customer', 1, NULL, '2026-01-05', '2026-02-04', 72000.00, 12960.00, 'Paid'),
(102, 'AR-2026-002', 'Customer', 2, NULL, '2026-01-20', '2026-02-19', 48500.00, 8730.00, 'Partially Paid'),
(103, 'AR-2026-003', 'Customer', 3, NULL, '2026-02-12', '2026-03-14', 96500.00, 17370.00, 'Overdue'),
(104, 'AR-2026-004', 'Customer', 4, NULL, '2026-03-10', '2026-04-09', 54000.00, 9720.00, 'Open'),
(105, 'AR-2026-005', 'Customer', 1, NULL, '2026-04-08', '2026-05-08', 88000.00, 15840.00, 'Partially Paid'),
(201, 'AP-2026-001', 'Vendor', NULL, 1, '2026-01-11', '2026-02-10', 18500.00, 3330.00, 'Paid'),
(202, 'AP-2026-002', 'Vendor', NULL, 2, '2026-02-06', '2026-03-08', 32500.00, 5850.00, 'Overdue'),
(203, 'AP-2026-003', 'Vendor', NULL, 3, '2026-03-14', '2026-04-13', 65000.00, 11700.00, 'Partially Paid'),
(204, 'AP-2026-004', 'Vendor', NULL, 4, '2026-04-18', '2026-05-18', 27600.00, 4968.00, 'Open');

INSERT INTO dbo.Payments
(PaymentID, InvoiceID, PaymentDate, PaymentAmount, PaymentMethod, BankReference) VALUES
(1001, 101, '2026-01-30', 84960.00, 'Bank Transfer', 'BNK-AR-001'),
(1002, 102, '2026-02-18', 30000.00, 'Bank Transfer', 'BNK-AR-002'),
(1003, 105, '2026-05-02', 55000.00, 'Cheque', 'CHQ-AR-005'),
(2001, 201, '2026-02-05', 21830.00, 'Bank Transfer', 'BNK-AP-001'),
(2002, 203, '2026-04-10', 40000.00, 'Bank Transfer', 'BNK-AP-003');

