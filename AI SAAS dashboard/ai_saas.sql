CREATE DATABASE ai_saas_intelligence;

USE ai_saas_intelligence;

-- =========================================================
-- AI SaaS Customer Usage & Cost Intelligence Platform
-- Database: ai_saas_intelligence
-- =========================================================


-- =========================================================
-- 1. CLIENTS
-- Companies that purchase NeuroScale AI products
-- =========================================================

CREATE TABLE clients (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    client_name VARCHAR(150) NOT NULL,
    industry VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    company_size VARCHAR(50),
    status ENUM('Active', 'Inactive', 'Suspended') DEFAULT 'Active',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);


-- =========================================================
-- 2. SUBSCRIPTIONS
-- Commercial subscription history of each client
-- =========================================================

CREATE TABLE subscriptions (
    subscription_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    plan_name VARCHAR(50) NOT NULL,
    monthly_fee DECIMAL(12,2) NOT NULL,
    max_requests BIGINT,
    max_tokens BIGINT,
    start_date DATE NOT NULL,
    end_date DATE,
    status ENUM('Active', 'Expired', 'Cancelled', 'Pending') DEFAULT 'Active',

    CONSTRAINT fk_subscription_client
        FOREIGN KEY (client_id)
        REFERENCES clients(client_id)
);


-- =========================================================
-- 3. PRODUCTS
-- AI SaaS products developed by NeuroScale AI
-- =========================================================

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL UNIQUE,
    category VARCHAR(100) NOT NULL,
    description TEXT,
    launch_date DATE,
    status ENUM('Active', 'Inactive', 'Beta') DEFAULT 'Active'
);


-- =========================================================
-- 4. CLIENT_PRODUCTS
-- Products purchased/enabled by each client
-- =========================================================

CREATE TABLE client_products (
    client_product_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    product_id INT NOT NULL,
    subscription_id INT NOT NULL,
    activation_date DATE NOT NULL,
    status ENUM('Active', 'Inactive', 'Suspended') DEFAULT 'Active',

    CONSTRAINT fk_client_product_client
        FOREIGN KEY (client_id)
        REFERENCES clients(client_id),

    CONSTRAINT fk_client_product_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    CONSTRAINT fk_client_product_subscription
        FOREIGN KEY (subscription_id)
        REFERENCES subscriptions(subscription_id),

    CONSTRAINT uq_client_product
        UNIQUE (client_id, product_id)
);


-- =========================================================
-- 5. USERS
-- Employees/end users belonging to client organizations
-- =========================================================

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    designation VARCHAR(100),
    department VARCHAR(100),
    country VARCHAR(100),
    status ENUM('Active', 'Inactive', 'Suspended') DEFAULT 'Active',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_user_client
        FOREIGN KEY (client_id)
        REFERENCES clients(client_id)
);


-- =========================================================
-- 6. USER_PRODUCT_ACCESS
-- Products each client user is authorized to use
-- =========================================================

CREATE TABLE user_product_access (
    access_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    client_product_id INT NOT NULL,
    role VARCHAR(50) DEFAULT 'User',
    granted_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Active', 'Revoked', 'Suspended') DEFAULT 'Active',

    CONSTRAINT fk_access_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_access_client_product
        FOREIGN KEY (client_product_id)
        REFERENCES client_products(client_product_id),

    CONSTRAINT uq_user_product_access
        UNIQUE (user_id, client_product_id)
);


-- =========================================================
-- 7. PROVIDERS
-- AI/LLM providers
-- =========================================================

CREATE TABLE providers (
    provider_id INT AUTO_INCREMENT PRIMARY KEY,
    provider_name VARCHAR(100) NOT NULL UNIQUE,
    website VARCHAR(255),
    status ENUM('Active', 'Inactive') DEFAULT 'Active'
);


-- =========================================================
-- 8. MODELS
-- AI models provided by providers
-- =========================================================

CREATE TABLE models (
    model_id INT AUTO_INCREMENT PRIMARY KEY,
    provider_id INT NOT NULL,
    model_name VARCHAR(150) NOT NULL,
    input_token_price DECIMAL(12,8) NOT NULL,
    output_token_price DECIMAL(12,8) NOT NULL,
    context_window INT,
    release_date DATE,
    status ENUM('Active', 'Deprecated', 'Inactive') DEFAULT 'Active',

    CONSTRAINT fk_model_provider
        FOREIGN KEY (provider_id)
        REFERENCES providers(provider_id),

    CONSTRAINT uq_provider_model
        UNIQUE (provider_id, model_name)
);


-- =========================================================
-- 9. REGIONS
-- Infrastructure/cloud regions handling API requests
-- =========================================================

CREATE TABLE regions (
    region_id INT AUTO_INCREMENT PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL UNIQUE,
    cloud_provider VARCHAR(50) NOT NULL,
    country VARCHAR(100) NOT NULL,
    status ENUM('Active', 'Inactive') DEFAULT 'Active'
);


-- =========================================================
-- 10. API_REQUESTS
-- Central fact table: every AI API interaction
-- =========================================================

CREATE TABLE api_requests (
    request_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    request_time DATETIME NOT NULL,
    user_id INT NOT NULL,
    client_product_id INT NOT NULL,
    model_id INT NOT NULL,
    region_id INT NOT NULL,
    prompt_tokens INT NOT NULL DEFAULT 0,
    completion_tokens INT NOT NULL DEFAULT 0,
    latency_ms INT NOT NULL,
    status ENUM('Success', 'Failed', 'Timeout', 'Rate Limited') NOT NULL,
    temperature DECIMAL(3,2),

    CONSTRAINT fk_request_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_request_client_product
        FOREIGN KEY (client_product_id)
        REFERENCES client_products(client_product_id),

    CONSTRAINT fk_request_model
        FOREIGN KEY (model_id)
        REFERENCES models(model_id),

    CONSTRAINT fk_request_region
        FOREIGN KEY (region_id)
        REFERENCES regions(region_id)
);


-- =========================================================
-- 11. COSTS
-- AI infrastructure/provider cost for each request
-- =========================================================

CREATE TABLE costs (
    cost_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    request_id BIGINT NOT NULL UNIQUE,
    input_cost DECIMAL(12,8) NOT NULL DEFAULT 0,
    output_cost DECIMAL(12,8) NOT NULL DEFAULT 0,
    total_cost DECIMAL(12,8) NOT NULL DEFAULT 0,
    currency CHAR(3) NOT NULL DEFAULT 'USD',
    billing_month DATE NOT NULL,

    CONSTRAINT fk_cost_request
        FOREIGN KEY (request_id)
        REFERENCES api_requests(request_id)
);


-- =========================================================
-- 12. FEEDBACK
-- Customer feedback for AI responses
-- =========================================================

CREATE TABLE feedback (
    feedback_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    request_id BIGINT NOT NULL UNIQUE,
    rating TINYINT NOT NULL,
    comment TEXT,
    submitted_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_feedback_request
        FOREIGN KEY (request_id)
        REFERENCES api_requests(request_id),

    CONSTRAINT chk_feedback_rating
        CHECK (rating BETWEEN 1 AND 5)
);


-- =========================================================
-- 13. ALERTS
-- Operational alerts generated from problematic requests
-- =========================================================

CREATE TABLE alerts (
    alert_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    request_id BIGINT NOT NULL UNIQUE,
    alert_type VARCHAR(100) NOT NULL,
    severity ENUM('Low', 'Medium', 'High', 'Critical') NOT NULL,
    resolved BOOLEAN DEFAULT FALSE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    resolved_at DATETIME,

    CONSTRAINT fk_alert_request
        FOREIGN KEY (request_id)
        REFERENCES api_requests(request_id)
);

SHOW TABLES;