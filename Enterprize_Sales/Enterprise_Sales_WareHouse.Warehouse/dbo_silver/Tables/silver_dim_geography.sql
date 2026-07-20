CREATE TABLE [dbo_silver].[silver_dim_geography] (

	[GeographyID] varchar(8000) NULL, 
	[Region] varchar(8000) NULL, 
	[Country] varchar(8000) NULL, 
	[State] varchar(8000) NULL, 
	[City] varchar(8000) NULL, 
	[FullLocationPath] varchar(8000) NOT NULL
);