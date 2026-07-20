-- Auto Generated (Do not modify) 3793610941E211A46060F569B751C910FE28A96FE3BD43152538455780CB8A80
create view "bronze"."silver_dim_customer" as with bronze_cust as (
    select * from "Enterprise_Sales_WareHouse"."bronze"."bronze_dim_customer"
),

split_names as (
    select
        CustomerID,
        CustomerName,
       
        CHARINDEX(' ', TRIM(CustomerName)) as space_pos,
        Segment,
        GeographyID
    from bronze_cust
    where CustomerID is not null
)

select
    CustomerID,
    CustomerName as FullName,
    
    
    case 
        when space_pos > 0 then SUBSTRING(TRIM(CustomerName), 1, space_pos - 1)
        else TRIM(CustomerName)
    end as FirstName,
    
    
    case 
        when space_pos > 0 then SUBSTRING(TRIM(CustomerName), space_pos + 1, LEN(CustomerName))
        else ''
    end as LastName,
    
    Segment,
    GeographyID
from split_names;