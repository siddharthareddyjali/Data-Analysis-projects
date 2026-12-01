-- =====================================================================
-- 01_create_database_and_tables.sql
-- Creates the database and a normalised schema (4 tables).
-- Run this BEFORE loading data with python/04_load_to_mysql.py
-- (the Python script also runs this file automatically).
-- Requires MySQL 8.0+ (CTEs and window functions).
-- =====================================================================
CREATE DATABASE IF NOT EXISTS telco_churn
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE telco_churn;

DROP VIEW  IF EXISTS vw_customer_360;
DROP VIEW  IF EXISTS vw_churn_by_segment;
DROP TABLE IF EXISTS churn_status;
DROP TABLE IF EXISTS billing;
DROP TABLE IF EXISTS services;
DROP TABLE IF EXISTS customers;

-- 1) WHO the customer is
CREATE TABLE customers (
    customer_id     VARCHAR(20) PRIMARY KEY,
    gender          VARCHAR(10) NOT NULL,
    senior_citizen  VARCHAR(3)  NOT NULL,
    partner         VARCHAR(3)  NOT NULL,
    dependents      VARCHAR(3)  NOT NULL
);

-- 2) WHAT services the customer uses
CREATE TABLE services (
    customer_id        VARCHAR(20) PRIMARY KEY,
    phone_service      VARCHAR(3)  NOT NULL,
    multiple_lines     VARCHAR(20) NOT NULL,
    internet_service   VARCHAR(20) NOT NULL,
    online_security    VARCHAR(25) NOT NULL,
    online_backup      VARCHAR(25) NOT NULL,
    device_protection  VARCHAR(25) NOT NULL,
    tech_support       VARCHAR(25) NOT NULL,
    streaming_tv       VARCHAR(25) NOT NULL,
    streaming_movies   VARCHAR(25) NOT NULL,
    has_internet       VARCHAR(3)  NOT NULL,
    num_addon_services TINYINT     NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 3) HOW the customer pays
CREATE TABLE billing (
    customer_id       VARCHAR(20) PRIMARY KEY,
    tenure_months     SMALLINT      NOT NULL,
    tenure_group      VARCHAR(20)   NOT NULL,
    contract          VARCHAR(20)   NOT NULL,
    paperless_billing VARCHAR(3)    NOT NULL,
    payment_method    VARCHAR(30)   NOT NULL,
    autopay           VARCHAR(3)    NOT NULL,
    monthly_charges   DECIMAL(8,2)  NOT NULL,
    total_charges     DECIMAL(10,2) NOT NULL,
    charge_segment    VARCHAR(20)   NOT NULL,
    avg_monthly_spend DECIMAL(8,2)  NOT NULL,
    lifetime_revenue  DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 4) WHETHER the customer left
CREATE TABLE churn_status (
    customer_id          VARCHAR(20) PRIMARY KEY,
    churn                VARCHAR(3)   NOT NULL,
    churn_flag           TINYINT      NOT NULL,
    monthly_revenue_lost DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
