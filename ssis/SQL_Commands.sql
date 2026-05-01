Create database MCP_DW
USE MCP_DW

DROP TABLE dim_company;
CREATE TABLE dim_company (
	company_id INT IDENTITY(1,1) CONSTRAINT PK_COMPANY PRIMARY KEY,
	company_name VARCHAR(100)
);

DROP TABLE dim_campaign;
CREATE TABLE dim_campaign (
	campaign_id INT IDENTITY(1,1) CONSTRAINT PK_CAMPAIGN PRIMARY KEY,
	campaign_type VARCHAR(100),
	duration INT,
	channels_used VARCHAR(100)
);

DROP TABLE dim_customer;
CREATE TABLE dim_customer (
	customer_segment_id INT IDENTITY(1,1) CONSTRAINT PK_CUSTOMER PRIMARY KEY,
	customer_segment VARCHAR(100),
	target_audience VARCHAR(100)
);

DROP TABLE dim_location;
CREATE TABLE dim_location (
	location_id INT IDENTITY(1,1) CONSTRAINT PK_LOCATION PRIMARY KEY,
	city VARCHAR(100),
	country VARCHAR(100) DEFAULT 'USA'
);

DROP TABLE dim_time;
CREATE TABLE dim_time (
	date_id DATETIME PRIMARY KEY,
	year INT,
	month INT,
	day INT,
	week INT,
	quarter INT
);
DROP TABLE fact_raw;
DROP TABLE raw_fact;
CREATE TABLE [fact_raw] (
    [fact_id] int,
    [company] varchar(100),
    [campaign_type] varchar(100),
    [target_audience] varchar(100),
    [channels_used] varchar(100),
    [conversion_rate] real,
    [acquisition_cost] money,
    [roi] real,
    [location] varchar(100),
    [language] varchar(100),
    [clicks] int,
    [impressions] int,
    [engagement_score] int,
    [customer_segment] varchar(100),
    [date] datetime,
    [_ingestion_timestamp] datetime,
    [_source_file] nvarchar(30),
    [duration] int
);

CREATE TABLE fact (
	fact_id INT IDENTITY(1,1) PRIMARY KEY,
	company_id INT,
	campaign_id INT,
	customer_segment_id INT,
	location_id INT,
	date_id DATETIME,
	clicks INT,
	impressions INT,
	conversion_rate FLOAT,
	acquisition_cost FLOAT,
	roi FLOAT,
	engagement_score FLOAT
);

select count(*) from fact_campaign_performance;

select * from fact_campaign_performance;

ALTER TABLE fact ADD CONSTRAINT FK_Company_dim FOREIGN KEY (company_id) REFERENCES dim_company(company_id)
ALTER TABLE fact ADD CONSTRAINT FK_Campaign_dim FOREIGN KEY (campaign_id) REFERENCES dim_campaign(campaign_id)
ALTER TABLE fact ADD CONSTRAINT FK_Customer_dim FOREIGN KEY (customer_segment_id) REFERENCES dim_customer(customer_segment_id)
ALTER TABLE fact ADD CONSTRAINT FK_Location_dim FOREIGN KEY (location_id) REFERENCES dim_location(location_id)
ALTER TABLE fact ADD CONSTRAINT FK_Time_dim FOREIGN KEY (date_id) REFERENCES dim_time(date_id)

ALTER TABLE fact
DROP CONSTRAINT FK_Company_dim;
ALTER TABLE fact
DROP CONSTRAINT FK_Campaign_dim;
ALTER TABLE fact
DROP CONSTRAINT FK_Customer_dim;
ALTER TABLE fact
DROP CONSTRAINT FK_Location_dim;
ALTER TABLE fact
DROP CONSTRAINT FK_Time_dim;

ALTER TABLE fact
DROP CONSTRAINT PK_LOCATION;

select top(20) * from raw_fact;
select top(20) * from dim_company;
select top(20) * from dim_campaign;
select top(20) * from dim_customer;
select top(20) * from dim_location;
select count(*) from dim_time;
select top(20) * from fact_campaign_performance;


Create table test(
	company_id INT IDENTITY(1,1) CONSTRAINT PK_COMPANY_TEST PRIMARY KEY,
	Company VARCHAR(100)
); 

