CREATE TABLE Orders (
    Row_ID          SMALLINT        PRIMARY KEY,
    Order_ID        NVARCHAR(50)    NOT NULL,
    Order_Date      DATE            NOT NULL,
    Ship_Date       DATE            NOT NULL,
    Ship_Mode       NVARCHAR(50)    NOT NULL,
    Customer_ID     NVARCHAR(50)    NOT NULL,
    Customer_Name   NVARCHAR(100)   NOT NULL,
    Segment         NVARCHAR(50)    NOT NULL,
    Country         NVARCHAR(50)    NOT NULL,
    City            NVARCHAR(50)    NOT NULL,
    State           NVARCHAR(50)    NOT NULL,
    Postal_Code     NVARCHAR(10)    NULL,        -- kept as text, not numeric
    Region          NVARCHAR(20)    NOT NULL,
    Product_ID      NVARCHAR(50)    NOT NULL,
    Category        NVARCHAR(50)    NOT NULL,
    Sub_Category    NVARCHAR(50)    NOT NULL,
    Product_Name    NVARCHAR(300)   NOT NULL,
    Sales           FLOAT           NOT NULL,
    Quantity        TINYINT         NOT NULL,
    Discount        FLOAT           NOT NULL,
    Profit          FLOAT           NULL         -- can be missing/uncalculated
    );