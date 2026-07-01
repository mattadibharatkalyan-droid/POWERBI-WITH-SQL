CREATE DATABASE FinanceAnalytics;
GO

USE FinanceAnalytics;
GO

CREATE TABLE dbo.Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(60) NOT NULL,
    Country VARCHAR(60) NOT NULL,
    CreditLimit DECIMAL(12, 2) NOT NULL
);

CREATE TABLE dbo.Vendors (
    VendorID INT PRIMARY KEY,
    VendorName VARCHAR(100) NOT NULL,
    Category VARCHAR(60) NOT NULL,
    City VARCHAR(60) NOT NULL,
    Country VARCHAR(60) NOT NULL
);

CREATE TABLE dbo.Invoices (
    InvoiceID INT PRIMARY KEY,
    InvoiceNumber VARCHAR(30) NOT NULL,
    PartyType VARCHAR(10) NOT NULL CHECK (PartyType IN ('Customer', 'Vendor')),
    CustomerID INT NULL,
    VendorID INT NULL,
    InvoiceDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    InvoiceAmount DECIMAL(12, 2) NOT NULL,
    TaxAmount DECIMAL(12, 2) NOT NULL,
    Status VARCHAR(20) NOT NULL CHECK (Status IN ('Open', 'Partially Paid', 'Paid', 'Overdue')),
    CONSTRAINT FK_Invoices_Customers FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID),
    CONSTRAINT FK_Invoices_Vendors FOREIGN KEY (VendorID) REFERENCES dbo.Vendors(VendorID)
);

CREATE TABLE dbo.Payments (
    PaymentID INT PRIMARY KEY,
    InvoiceID INT NOT NULL,
    PaymentDate DATE NOT NULL,
    PaymentAmount DECIMAL(12, 2) NOT NULL,
    PaymentMethod VARCHAR(30) NOT NULL,
    BankReference VARCHAR(40) NOT NULL,
    CONSTRAINT FK_Payments_Invoices FOREIGN KEY (InvoiceID) REFERENCES dbo.Invoices(InvoiceID)
);

