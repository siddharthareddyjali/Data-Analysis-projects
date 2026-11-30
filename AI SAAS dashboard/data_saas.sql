USE ai_saas_intelligence;

INSERT INTO clients
(client_name, industry, country, company_size, status)
VALUES
('Apex Financial Services', 'Banking', 'India', 'Enterprise', 'Active'),
('NorthStar Insurance', 'Insurance', 'USA', 'Enterprise', 'Active'),
('MedCore Health Systems', 'Healthcare', 'India', 'Enterprise', 'Active'),
('Vertex Retail Group', 'Retail', 'USA', 'Large', 'Active'),
('BlueWave Logistics', 'Logistics', 'Singapore', 'Large', 'Active'),
('Pinnacle Legal Partners', 'Legal', 'UK', 'Medium', 'Active'),
('NovaTech Solutions', 'Technology', 'India', 'Large', 'Active'),
('GreenGrid Energy', 'Energy', 'Germany', 'Enterprise', 'Active'),
('UrbanBuild Infrastructure', 'Construction', 'UAE', 'Large', 'Active'),
('EduSphere Network', 'Education', 'India', 'Medium', 'Active'),
('CloudBridge Telecom', 'Telecommunications', 'USA', 'Enterprise', 'Active'),
('PrimeAuto Mobility', 'Automotive', 'Germany', 'Large', 'Active'),
('HarborTrade Finance', 'Financial Services', 'Singapore', 'Enterprise', 'Active'),
('LifeSpring Pharma', 'Pharmaceuticals', 'India', 'Large', 'Active'),
('MarketPulse Commerce', 'E-Commerce', 'USA', 'Large', 'Active'),
('SecureNet Systems', 'Cybersecurity', 'UK', 'Medium', 'Active'),
('GlobalFoods Corporation', 'Food & Beverage', 'USA', 'Enterprise', 'Active'),
('Skyline Travel Group', 'Travel', 'UAE', 'Medium', 'Active'),
('BrightWorks Media', 'Media', 'India', 'Medium', 'Active'),
('Atlas Consulting Group', 'Consulting', 'UK', 'Large', 'Active');

INSERT INTO products
(product_name, category, description, launch_date, status)
VALUES
(
    'LegalGPT',
    'Legal AI',
    'AI assistant for legal document analysis and contract intelligence',
    '2025-01-15',
    'Active'
),
(
    'FinanceGPT',
    'Financial AI',
    'AI assistant for financial analysis and reporting',
    '2025-02-10',
    'Active'
),
(
    'MedicalGPT',
    'Healthcare AI',
    'AI assistant for medical document and clinical information analysis',
    '2025-03-05',
    'Active'
),
(
    'RetailGPT',
    'Retail AI',
    'AI platform for customer and product intelligence',
    '2025-04-20',
    'Active'
),
(
    'CodePilot AI',
    'Developer AI',
    'AI coding and software development assistant',
    '2025-01-25',
    'Active'
),
(
    'SupportAI',
    'Customer Service AI',
    'AI-powered customer support and ticket resolution assistant',
    '2025-05-12',
    'Active'
),
(
    'DocumentIQ',
    'Document AI',
    'AI-powered document extraction and summarization platform',
    '2025-06-01',
    'Active'
),
(
    'MeetingMind',
    'Productivity AI',
    'AI meeting transcription, summarization and action tracking',
    '2025-07-15',
    'Active'
);

INSERT INTO providers
(provider_name, website, status)
VALUES
('OpenAI', 'https://openai.com', 'Active'),
('Google', 'https://ai.google.dev', 'Active'),
('Anthropic', 'https://www.anthropic.com', 'Active'),
('DeepSeek', 'https://www.deepseek.com', 'Active'),
('Mistral AI', 'https://mistral.ai', 'Active');

INSERT INTO models
(
    provider_id,
    model_name,
    input_token_price,
    output_token_price,
    context_window,
    release_date,
    status
)
VALUES

-- OpenAI
(1, 'GPT-5', 0.00000125, 0.00001000, 400000, '2025-08-07', 'Active'),
(1, 'GPT-5 Mini', 0.00000025, 0.00000200, 400000, '2025-08-07', 'Active'),

-- Google
(2, 'Gemini 2.5 Pro', 0.00000125, 0.00001000, 1000000, '2025-03-25', 'Active'),
(2, 'Gemini 2.5 Flash', 0.00000030, 0.00000250, 1000000, '2025-04-17', 'Active'),

-- Anthropic
(3, 'Claude Sonnet 4', 0.00000300, 0.00001500, 200000, '2025-05-22', 'Active'),
(3, 'Claude Haiku 3.5', 0.00000080, 0.00000400, 200000, '2024-10-22', 'Active'),

-- DeepSeek
(4, 'DeepSeek V3', 0.00000020, 0.00000080, 128000, '2024-12-26', 'Active'),

-- Mistral
(5, 'Mistral Large', 0.00000200, 0.00000600, 128000, '2024-11-18', 'Active');

INSERT INTO regions
(region_name, cloud_provider, country, status)
VALUES
('US East', 'AWS', 'USA', 'Active'),
('US West', 'Azure', 'USA', 'Active'),
('India Central', 'Azure', 'India', 'Active'),
('India South', 'AWS', 'India', 'Active'),
('Europe West', 'Azure', 'Germany', 'Active'),
('Singapore', 'AWS', 'Singapore', 'Active'),
('UK South', 'Azure', 'UK', 'Active'),
('UAE North', 'AWS', 'UAE', 'Active');


INSERT INTO subscriptions
(
    client_id,
    plan_name,
    monthly_fee,
    max_requests,
    max_tokens,
    start_date,
    end_date,
    status
)
VALUES

-- Client 1: Apex Financial Services
(1, 'Professional', 7500.00, 500000, 500000000,
 '2025-01-01', '2025-06-30', 'Expired'),

(1, 'Enterprise', 30000.00, 5000000, 5000000000,
 '2025-07-01', NULL, 'Active'),


-- Client 2: NorthStar Insurance
(2, 'Business', 15000.00, 1500000, 1500000000,
 '2025-01-01', NULL, 'Active'),


-- Client 3: MedCore Health Systems
(3, 'Enterprise', 30000.00, 5000000, 5000000000,
 '2025-01-01', NULL, 'Active'),


-- Client 4: Vertex Retail Group
(4, 'Professional', 7500.00, 500000, 500000000,
 '2025-02-01', NULL, 'Active'),


-- Client 5: BlueWave Logistics
(5, 'Business', 15000.00, 1500000, 1500000000,
 '2025-01-15', NULL, 'Active'),


-- Client 6: Pinnacle Legal Partners
(6, 'Starter', 2500.00, 100000, 100000000,
 '2025-03-01', '2025-08-31', 'Expired'),

(6, 'Professional', 7500.00, 500000, 500000000,
 '2025-09-01', NULL, 'Active'),


-- Client 7: NovaTech Solutions
(7, 'Business', 15000.00, 1500000, 1500000000,
 '2025-01-01', NULL, 'Active'),


-- Client 8: GreenGrid Energy
(8, 'Enterprise', 30000.00, 5000000, 5000000000,
 '2025-01-01', NULL, 'Active'),


-- Client 9: UrbanBuild Infrastructure
(9, 'Business', 15000.00, 1500000, 1500000000,
 '2025-02-15', NULL, 'Active'),


-- Client 10: EduSphere Network
(10, 'Starter', 2500.00, 100000, 100000000,
 '2025-04-01', NULL, 'Active'),


-- Client 11: CloudBridge Telecom
(11, 'Enterprise', 30000.00, 5000000, 5000000000,
 '2025-01-01', NULL, 'Active'),


-- Client 12: PrimeAuto Mobility
(12, 'Business', 15000.00, 1500000, 1500000000,
 '2025-01-01', NULL, 'Active'),


-- Client 13: HarborTrade Finance
(13, 'Enterprise', 30000.00, 5000000, 5000000000,
 '2025-01-01', NULL, 'Active'),


-- Client 14: LifeSpring Pharma
(14, 'Professional', 7500.00, 500000, 500000000,
 '2025-02-01', NULL, 'Active'),


-- Client 15: MarketPulse Commerce
(15, 'Business', 15000.00, 1500000, 1500000000,
 '2025-01-01', NULL, 'Active'),


-- Client 16: SecureNet Systems
(16, 'Professional', 7500.00, 500000, 500000000,
 '2025-03-01', NULL, 'Active'),


-- Client 17: GlobalFoods Corporation
(17, 'Enterprise', 30000.00, 5000000, 5000000000,
 '2025-01-01', NULL, 'Active'),


-- Client 18: Skyline Travel Group
(18, 'Starter', 2500.00, 100000, 100000000,
 '2025-05-01', NULL, 'Active'),


-- Client 19: BrightWorks Media
(19, 'Professional', 7500.00, 500000, 500000000,
 '2025-02-01', NULL, 'Active'),


-- Client 20: Atlas Consulting Group
(20, 'Business', 15000.00, 1500000, 1500000000,
 '2025-01-01', NULL, 'Active');
 
 INSERT INTO client_products
(
    client_id,
    product_id,
    subscription_id,
    activation_date,
    status
)
VALUES

-- 1. Apex Financial Services
(1, 2, 2, '2025-07-01', 'Active'),  -- FinanceGPT
(1, 7, 2, '2025-07-01', 'Active'),  -- DocumentIQ
(1, 6, 2, '2025-07-01', 'Active'),  -- SupportAI


-- 2. NorthStar Insurance
(2, 7, 3, '2025-01-01', 'Active'),  -- DocumentIQ
(2, 6, 3, '2025-01-01', 'Active'),  -- SupportAI
(2, 8, 3, '2025-01-01', 'Active'),  -- MeetingMind


-- 3. MedCore Health Systems
(3, 3, 4, '2025-01-01', 'Active'),  -- MedicalGPT
(3, 7, 4, '2025-01-01', 'Active'),  -- DocumentIQ
(3, 8, 4, '2025-01-01', 'Active'),  -- MeetingMind


-- 4. Vertex Retail Group
(4, 4, 5, '2025-02-01', 'Active'),  -- RetailGPT
(4, 6, 5, '2025-02-01', 'Active'),  -- SupportAI
(4, 7, 5, '2025-02-01', 'Active'),  -- DocumentIQ


-- 5. BlueWave Logistics
(5, 6, 6, '2025-01-15', 'Active'),  -- SupportAI
(5, 7, 6, '2025-01-15', 'Active'),  -- DocumentIQ
(5, 8, 6, '2025-01-15', 'Active'),  -- MeetingMind


-- 6. Pinnacle Legal Partners
(6, 8, 8, '2025-09-01', 'Active'),  -- MeetingMind
(6, 7, 8, '2025-09-01', 'Active'),  -- DocumentIQ


-- 7. NovaTech Solutions
(7, 5, 9, '2025-01-01', 'Active'),  -- CodePilot AI
(7, 7, 9, '2025-01-01', 'Active'),  -- DocumentIQ
(7, 8, 9, '2025-01-01', 'Active'),  -- MeetingMind


-- 8. GreenGrid Energy
(8, 7, 10, '2025-01-01', 'Active'), -- DocumentIQ
(8, 8, 10, '2025-01-01', 'Active'), -- MeetingMind
(8, 6, 10, '2025-01-01', 'Active'), -- SupportAI


-- 9. UrbanBuild Infrastructure
(9, 6, 11, '2025-02-15', 'Active'), -- SupportAI
(9, 7, 11, '2025-02-15', 'Active'), -- DocumentIQ


-- 10. EduSphere Network
(10, 8, 12, '2025-04-01', 'Active'), -- MeetingMind
(10, 7, 12, '2025-04-01', 'Active'), -- DocumentIQ


-- 11. CloudBridge Telecom
(11, 5, 13, '2025-01-01', 'Active'), -- CodePilot AI
(11, 6, 13, '2025-01-01', 'Active'), -- SupportAI
(11, 7, 13, '2025-01-01', 'Active'), -- DocumentIQ


-- 12. PrimeAuto Mobility
(12, 5, 14, '2025-01-01', 'Active'), -- CodePilot AI
(12, 7, 14, '2025-01-01', 'Active'), -- DocumentIQ
(12, 8, 14, '2025-01-01', 'Active'), -- MeetingMind


-- 13. HarborTrade Finance
(13, 2, 15, '2025-01-01', 'Active'), -- FinanceGPT
(13, 7, 15, '2025-01-01', 'Active'), -- DocumentIQ
(13, 8, 15, '2025-01-01', 'Active'), -- MeetingMind


-- 14. LifeSpring Pharma
(14, 3, 16, '2025-02-01', 'Active'), -- MedicalGPT
(14, 7, 16, '2025-02-01', 'Active'), -- DocumentIQ


-- 15. MarketPulse Commerce
(15, 4, 17, '2025-01-01', 'Active'), -- RetailGPT
(15, 6, 17, '2025-01-01', 'Active'), -- SupportAI
(15, 8, 17, '2025-01-01', 'Active'), -- MeetingMind


-- 16. SecureNet Systems
(16, 5, 18, '2025-03-01', 'Active'), -- CodePilot AI
(16, 7, 18, '2025-03-01', 'Active'), -- DocumentIQ


-- 17. GlobalFoods Corporation
(17, 4, 19, '2025-01-01', 'Active'), -- RetailGPT
(17, 6, 19, '2025-01-01', 'Active'), -- SupportAI
(17, 7, 19, '2025-01-01', 'Active'), -- DocumentIQ


-- 18. Skyline Travel Group
(18, 6, 20, '2025-05-01', 'Active'), -- SupportAI
(18, 8, 20, '2025-05-01', 'Active'), -- MeetingMind


-- 19. BrightWorks Media
(19, 8, 21, '2025-02-01', 'Active'), -- MeetingMind
(19, 6, 21, '2025-02-01', 'Active'), -- SupportAI


-- 20. Atlas Consulting Group
(20, 7, 22, '2025-01-01', 'Active'), -- DocumentIQ
(20, 8, 22, '2025-01-01', 'Active'), -- MeetingMind
(20, 6, 22, '2025-01-01', 'Active'); -- SupportAI

INSERT INTO users
(
    client_id,
    full_name,
    email,
    designation,
    department,
    country,
    status
)
VALUES

-- =========================================================
-- 1. Apex Financial Services
-- =========================================================

(1, 'Arjun Mehta', 'arjun.mehta@apexfinancial.com',
 'Senior Financial Analyst', 'Finance', 'India', 'Active'),

(1, 'Sneha Rao', 'sneha.rao@apexfinancial.com',
 'Legal Counsel', 'Legal', 'India', 'Active'),

(1, 'Rahul Verma', 'rahul.verma@apexfinancial.com',
 'Software Engineer', 'Technology', 'India', 'Active'),

(1, 'Priya Nair', 'priya.nair@apexfinancial.com',
 'Risk Analyst', 'Risk', 'India', 'Active'),

(1, 'Vikram Shah', 'vikram.shah@apexfinancial.com',
 'Product Manager', 'Product', 'India', 'Active'),


-- =========================================================
-- 2. NorthStar Insurance
-- =========================================================

(2, 'James Carter', 'james.carter@northstarinsurance.com',
 'Underwriting Manager', 'Underwriting', 'USA', 'Active'),

(2, 'Emily Wilson', 'emily.wilson@northstarinsurance.com',
 'Claims Analyst', 'Claims', 'USA', 'Active'),

(2, 'Michael Brown', 'michael.brown@northstarinsurance.com',
 'Software Engineer', 'Technology', 'USA', 'Active'),

(2, 'Olivia Davis', 'olivia.davis@northstarinsurance.com',
 'Risk Manager', 'Risk', 'USA', 'Active'),

(2, 'Daniel Miller', 'daniel.miller@northstarinsurance.com',
 'Operations Manager', 'Operations', 'USA', 'Active'),


-- =========================================================
-- 3. MedCore Health Systems
-- =========================================================

(3, 'Ananya Sharma', 'ananya.sharma@medcorehealth.com',
 'Clinical Analyst', 'Clinical', 'India', 'Active'),

(3, 'Rohan Kapoor', 'rohan.kapoor@medcorehealth.com',
 'Medical Researcher', 'Research', 'India', 'Active'),

(3, 'Kavya Iyer', 'kavya.iyer@medcorehealth.com',
 'Data Scientist', 'Technology', 'India', 'Active'),

(3, 'Aditya Menon', 'aditya.menon@medcorehealth.com',
 'Operations Manager', 'Operations', 'India', 'Active'),

(3, 'Meera Joshi', 'meera.joshi@medcorehealth.com',
 'Compliance Analyst', 'Compliance', 'India', 'Active'),


-- =========================================================
-- 4. Vertex Retail Group
-- =========================================================

(4, 'Ethan Johnson', 'ethan.johnson@vertexretail.com',
 'Retail Analyst', 'Analytics', 'USA', 'Active'),

(4, 'Sophia Martinez', 'sophia.martinez@vertexretail.com',
 'Marketing Manager', 'Marketing', 'USA', 'Active'),

(4, 'Noah Anderson', 'noah.anderson@vertexretail.com',
 'Software Engineer', 'Technology', 'USA', 'Active'),

(4, 'Ava Thompson', 'ava.thompson@vertexretail.com',
 'Customer Experience Manager', 'Customer Experience', 'USA', 'Active'),

(4, 'Liam Taylor', 'liam.taylor@vertexretail.com',
 'Product Analyst', 'Product', 'USA', 'Active'),


-- =========================================================
-- 5. BlueWave Logistics
-- =========================================================

(5, 'Wei Ming', 'wei.ming@bluewavelogistics.com',
 'Logistics Analyst', 'Operations', 'Singapore', 'Active'),

(5, 'Grace Tan', 'grace.tan@bluewavelogistics.com',
 'Supply Chain Manager', 'Supply Chain', 'Singapore', 'Active'),

(5, 'Daniel Lim', 'daniel.lim@bluewavelogistics.com',
 'Software Engineer', 'Technology', 'Singapore', 'Active'),

(5, 'Chloe Wong', 'chloe.wong@bluewavelogistics.com',
 'Operations Analyst', 'Operations', 'Singapore', 'Active'),

(5, 'Ryan Koh', 'ryan.koh@bluewavelogistics.com',
 'Product Manager', 'Product', 'Singapore', 'Active'),


-- =========================================================
-- 6. Pinnacle Legal Partners
-- =========================================================

(6, 'Oliver Smith', 'oliver.smith@pinnaclelegal.com',
 'Senior Attorney', 'Legal', 'UK', 'Active'),

(6, 'Amelia Jones', 'amelia.jones@pinnaclelegal.com',
 'Legal Analyst', 'Legal', 'UK', 'Active'),

(6, 'George Williams', 'george.williams@pinnaclelegal.com',
 'Partner', 'Legal', 'UK', 'Active'),

(6, 'Isla Brown', 'isla.brown@pinnaclelegal.com',
 'Compliance Specialist', 'Compliance', 'UK', 'Active'),

(6, 'Harry Taylor', 'harry.taylor@pinnaclelegal.com',
 'Technology Manager', 'Technology', 'UK', 'Active'),


-- =========================================================
-- 7. NovaTech Solutions
-- =========================================================

(7, 'Siddharth Rao', 'siddharth.rao@novatech.com',
 'Senior Software Engineer', 'Engineering', 'India', 'Active'),

(7, 'Neha Reddy', 'neha.reddy@novatech.com',
 'Data Scientist', 'Data Science', 'India', 'Active'),

(7, 'Karan Gupta', 'karan.gupta@novatech.com',
 'ML Engineer', 'AI/ML', 'India', 'Active'),

(7, 'Isha Patel', 'isha.patel@novatech.com',
 'Product Manager', 'Product', 'India', 'Active'),

(7, 'Manish Kumar', 'manish.kumar@novatech.com',
 'DevOps Engineer', 'Engineering', 'India', 'Active'),


-- =========================================================
-- 8. GreenGrid Energy
-- =========================================================

(8, 'Lukas Weber', 'lukas.weber@greengridenergy.com',
 'Energy Analyst', 'Analytics', 'Germany', 'Active'),

(8, 'Emma Fischer', 'emma.fischer@greengridenergy.com',
 'Sustainability Manager', 'Sustainability', 'Germany', 'Active'),

(8, 'Felix Schneider', 'felix.schneider@greengridenergy.com',
 'Data Engineer', 'Technology', 'Germany', 'Active'),

(8, 'Hannah Becker', 'hannah.becker@greengridenergy.com',
 'Operations Manager', 'Operations', 'Germany', 'Active'),

(8, 'Paul Wagner', 'paul.wagner@greengridenergy.com',
 'Research Analyst', 'Research', 'Germany', 'Active'),


-- =========================================================
-- 9. UrbanBuild Infrastructure
-- =========================================================

(9, 'Omar Hassan', 'omar.hassan@urbanbuild.ae',
 'Project Manager', 'Projects', 'UAE', 'Active'),

(9, 'Fatima Ali', 'fatima.ali@urbanbuild.ae',
 'Planning Engineer', 'Engineering', 'UAE', 'Active'),

(9, 'Ahmed Khan', 'ahmed.khan@urbanbuild.ae',
 'Data Analyst', 'Analytics', 'UAE', 'Active'),

(9, 'Mariam Noor', 'mariam.noor@urbanbuild.ae',
 'Operations Manager', 'Operations', 'UAE', 'Active'),

(9, 'Yusuf Rahman', 'yusuf.rahman@urbanbuild.ae',
 'Technology Lead', 'Technology', 'UAE', 'Active'),


-- =========================================================
-- 10. EduSphere Network
-- =========================================================

(10, 'Aarav Singh', 'aarav.singh@edusphere.in',
 'Academic Coordinator', 'Academics', 'India', 'Active'),

(10, 'Diya Rao', 'diya.rao@edusphere.in',
 'Content Manager', 'Content', 'India', 'Active'),

(10, 'Vivek Joshi', 'vivek.joshi@edusphere.in',
 'Data Analyst', 'Analytics', 'India', 'Active'),

(10, 'Pooja Nair', 'pooja.nair@edusphere.in',
 'Operations Manager', 'Operations', 'India', 'Active'),

(10, 'Arjun Patel', 'arjun.patel@edusphere.in',
 'Software Developer', 'Technology', 'India', 'Active'),


-- =========================================================
-- 11. CloudBridge Telecom
-- =========================================================

(11, 'William Harris', 'william.harris@cloudbridge.com',
 'Network Engineer', 'Engineering', 'USA', 'Active'),

(11, 'Charlotte Clark', 'charlotte.clark@cloudbridge.com',
 'Customer Success Manager', 'Customer Success', 'USA', 'Active'),

(11, 'Benjamin Lewis', 'benjamin.lewis@cloudbridge.com',
 'Software Engineer', 'Technology', 'USA', 'Active'),

(11, 'Mia Walker', 'mia.walker@cloudbridge.com',
 'Data Analyst', 'Analytics', 'USA', 'Active'),

(11, 'Henry Hall', 'henry.hall@cloudbridge.com',
 'Product Manager', 'Product', 'USA', 'Active'),


-- =========================================================
-- 12. PrimeAuto Mobility
-- =========================================================

(12, 'Hans Müller', 'hans.mueller@primeauto.de',
 'Automotive Engineer', 'Engineering', 'Germany', 'Active'),

(12, 'Anna Schmidt', 'anna.schmidt@primeauto.de',
 'Data Scientist', 'Data Science', 'Germany', 'Active'),

(12, 'Max Bauer', 'max.bauer@primeauto.de',
 'Software Engineer', 'Technology', 'Germany', 'Active'),

(12, 'Laura Klein', 'laura.klein@primeauto.de',
 'Product Manager', 'Product', 'Germany', 'Active'),

(12, 'Jonas Wolf', 'jonas.wolf@primeauto.de',
 'Operations Analyst', 'Operations', 'Germany', 'Active'),


-- =========================================================
-- 13. HarborTrade Finance
-- =========================================================

(13, 'Jun Wei', 'jun.wei@harbortrade.sg',
 'Financial Analyst', 'Finance', 'Singapore', 'Active'),

(13, 'Sarah Lee', 'sarah.lee@harbortrade.sg',
 'Risk Manager', 'Risk', 'Singapore', 'Active'),

(13, 'Marcus Ong', 'marcus.ong@harbortrade.sg',
 'Technology Lead', 'Technology', 'Singapore', 'Active'),

(13, 'Rachel Lim', 'rachel.lim@harbortrade.sg',
 'Compliance Manager', 'Compliance', 'Singapore', 'Active'),

(13, 'Kevin Tan', 'kevin.tan@harbortrade.sg',
 'Data Analyst', 'Analytics', 'Singapore', 'Active'),


-- =========================================================
-- 14. LifeSpring Pharma
-- =========================================================

(14, 'Arvind Kumar', 'arvind.kumar@lifespringpharma.in',
 'Research Scientist', 'Research', 'India', 'Active'),

(14, 'Nisha Verma', 'nisha.verma@lifespringpharma.in',
 'Clinical Analyst', 'Clinical', 'India', 'Active'),

(14, 'Suresh Reddy', 'suresh.reddy@lifespringpharma.in',
 'Data Scientist', 'Data Science', 'India', 'Active'),

(14, 'Anjali Shah', 'anjali.shah@lifespringpharma.in',
 'Regulatory Manager', 'Regulatory', 'India', 'Active'),

(14, 'Ravi Menon', 'ravi.menon@lifespringpharma.in',
 'IT Manager', 'Technology', 'India', 'Active'),


-- =========================================================
-- 15. MarketPulse Commerce
-- =========================================================

(15, 'Ethan Moore', 'ethan.moore@marketpulse.com',
 'E-Commerce Analyst', 'Analytics', 'USA', 'Active'),

(15, 'Lily Martin', 'lily.martin@marketpulse.com',
 'Marketing Manager', 'Marketing', 'USA', 'Active'),

(15, 'James White', 'james.white@marketpulse.com',
 'Software Engineer', 'Technology', 'USA', 'Active'),

(15, 'Ella Harris', 'ella.harris@marketpulse.com',
 'Customer Experience Lead', 'Customer Experience', 'USA', 'Active'),

(15, 'Alexander Clark', 'alexander.clark@marketpulse.com',
 'Product Manager', 'Product', 'USA', 'Active'),


-- =========================================================
-- 16. SecureNet Systems
-- =========================================================

(16, 'Thomas Wilson', 'thomas.wilson@securenet.co.uk',
 'Cybersecurity Engineer', 'Security', 'UK', 'Active'),

(16, 'Sophie Evans', 'sophie.evans@securenet.co.uk',
 'Security Analyst', 'Security', 'UK', 'Active'),

(16, 'Jack Thomas', 'jack.thomas@securenet.co.uk',
 'Software Engineer', 'Engineering', 'UK', 'Active'),

(16, 'Emily Roberts', 'emily.roberts@securenet.co.uk',
 'Data Analyst', 'Analytics', 'UK', 'Active'),

(16, 'Charlie Edwards', 'charlie.edwards@securenet.co.uk',
 'Technology Manager', 'Technology', 'UK', 'Active'),


-- =========================================================
-- 17. GlobalFoods Corporation
-- =========================================================

(17, 'Matthew Johnson', 'matthew.johnson@globalfoods.com',
 'Supply Chain Manager', 'Supply Chain', 'USA', 'Active'),

(17, 'Abigail Brown', 'abigail.brown@globalfoods.com',
 'Marketing Analyst', 'Marketing', 'USA', 'Active'),

(17, 'Daniel Davis', 'daniel.davis@globalfoods.com',
 'Data Scientist', 'Analytics', 'USA', 'Active'),

(17, 'Elizabeth Wilson', 'elizabeth.wilson@globalfoods.com',
 'Operations Manager', 'Operations', 'USA', 'Active'),

(17, 'Samuel Martinez', 'samuel.martinez@globalfoods.com',
 'Product Manager', 'Product', 'USA', 'Active'),


-- =========================================================
-- 18. Skyline Travel Group
-- =========================================================

(18, 'Ali Hassan', 'ali.hassan@skylinetravel.ae',
 'Travel Operations Manager', 'Operations', 'UAE', 'Active'),

(18, 'Noor Ahmed', 'noor.ahmed@skylinetravel.ae',
 'Customer Experience Analyst', 'Customer Experience', 'UAE', 'Active'),

(18, 'Omar Khalid', 'omar.khalid@skylinetravel.ae',
 'Technology Lead', 'Technology', 'UAE', 'Active'),

(18, 'Layla Farooq', 'layla.farooq@skylinetravel.ae',
 'Marketing Manager', 'Marketing', 'UAE', 'Active'),

(18, 'Hadi Rahman', 'hadi.rahman@skylinetravel.ae',
 'Data Analyst', 'Analytics', 'UAE', 'Active'),


-- =========================================================
-- 19. BrightWorks Media
-- =========================================================

(19, 'Rahul Malhotra', 'rahul.malhotra@brightworks.in',
 'Content Strategist', 'Content', 'India', 'Active'),

(19, 'Shreya Kapoor', 'shreya.kapoor@brightworks.in',
 'Marketing Manager', 'Marketing', 'India', 'Active'),

(19, 'Amit Joshi', 'amit.joshi@brightworks.in',
 'Data Analyst', 'Analytics', 'India', 'Active'),

(19, 'Riya Sharma', 'riya.sharma@brightworks.in',
 'Product Manager', 'Product', 'India', 'Active'),

(19, 'Naveen Rao', 'naveen.rao@brightworks.in',
 'Software Engineer', 'Technology', 'India', 'Active'),


-- =========================================================
-- 20. Atlas Consulting Group
-- =========================================================

(20, 'James Anderson', 'james.anderson@atlasconsulting.co.uk',
 'Management Consultant', 'Consulting', 'UK', 'Active'),

(20, 'Emma Thompson', 'emma.thompson@atlasconsulting.co.uk',
 'Business Analyst', 'Analytics', 'UK', 'Active'),

(20, 'Oliver Martin', 'oliver.martin@atlasconsulting.co.uk',
 'Technology Consultant', 'Technology', 'UK', 'Active'),

(20, 'Sophia Walker', 'sophia.walker@atlasconsulting.co.uk',
 'Project Manager', 'Projects', 'UK', 'Active'),

(20, 'George Harris', 'george.harris@atlasconsulting.co.uk',
 'Data Consultant', 'Data Science', 'UK', 'Active');
 
 INSERT INTO user_product_access
(
    user_id,
    client_product_id,
    role,
    granted_at,
    status
)
VALUES

-- =========================================================
-- 1. Apex Financial Services
-- client_product IDs: 1 FinanceGPT, 2 DocumentIQ, 3 SupportAI
-- users: 1-5
-- =========================================================

(1, 1, 'Analyst', '2025-07-01', 'Active'),
(1, 2, 'Analyst', '2025-07-01', 'Active'),

(2, 2, 'Legal User', '2025-07-01', 'Active'),

(3, 1, 'Developer', '2025-07-01', 'Active'),
(3, 2, 'Developer', '2025-07-01', 'Active'),
(3, 3, 'Developer', '2025-07-01', 'Active'),

(4, 1, 'Analyst', '2025-07-01', 'Active'),

(5, 1, 'Admin', '2025-07-01', 'Active'),
(5, 3, 'Admin', '2025-07-01', 'Active'),


-- =========================================================
-- 2. NorthStar Insurance
-- client_product IDs: 4 DocumentIQ, 5 SupportAI, 6 MeetingMind
-- users: 6-10
-- =========================================================

(6, 4, 'Manager', '2025-01-01', 'Active'),
(6, 6, 'Manager', '2025-01-01', 'Active'),

(7, 4, 'Analyst', '2025-01-01', 'Active'),
(7, 5, 'Analyst', '2025-01-01', 'Active'),

(8, 5, 'Developer', '2025-01-01', 'Active'),

(9, 4, 'Manager', '2025-01-01', 'Active'),
(9, 6, 'Manager', '2025-01-01', 'Active'),

(10, 5, 'Manager', '2025-01-01', 'Active'),
(10, 6, 'Manager', '2025-01-01', 'Active'),


-- =========================================================
-- 3. MedCore Health Systems
-- client_product IDs: 7 MedicalGPT, 8 DocumentIQ, 9 MeetingMind
-- users: 11-15
-- =========================================================

(11, 7, 'Clinical User', '2025-01-01', 'Active'),
(11, 8, 'Clinical User', '2025-01-01', 'Active'),

(12, 7, 'Researcher', '2025-01-01', 'Active'),
(12, 8, 'Researcher', '2025-01-01', 'Active'),
(12, 9, 'Researcher', '2025-01-01', 'Active'),

(13, 8, 'Developer', '2025-01-01', 'Active'),

(14, 9, 'Manager', '2025-01-01', 'Active'),

(15, 7, 'Compliance User', '2025-01-01', 'Active'),
(15, 8, 'Compliance User', '2025-01-01', 'Active'),


-- =========================================================
-- 4. Vertex Retail Group
-- client_product IDs: 10 RetailGPT, 11 SupportAI, 12 DocumentIQ
-- users: 16-20
-- =========================================================

(16, 10, 'Analyst', '2025-02-01', 'Active'),
(16, 12, 'Analyst', '2025-02-01', 'Active'),

(17, 10, 'Manager', '2025-02-01', 'Active'),
(17, 11, 'Manager', '2025-02-01', 'Active'),

(18, 11, 'Developer', '2025-02-01', 'Active'),

(19, 10, 'Manager', '2025-02-01', 'Active'),
(19, 11, 'Manager', '2025-02-01', 'Active'),

(20, 10, 'Analyst', '2025-02-01', 'Active'),
(20, 12, 'Analyst', '2025-02-01', 'Active'),


-- =========================================================
-- 5. BlueWave Logistics
-- client_product IDs: 13 SupportAI, 14 DocumentIQ, 15 MeetingMind
-- users: 21-25
-- =========================================================

(21, 13, 'Analyst', '2025-01-15', 'Active'),
(21, 14, 'Analyst', '2025-01-15', 'Active'),

(22, 13, 'Manager', '2025-01-15', 'Active'),
(22, 15, 'Manager', '2025-01-15', 'Active'),

(23, 13, 'Developer', '2025-01-15', 'Active'),
(23, 14, 'Developer', '2025-01-15', 'Active'),

(24, 14, 'Analyst', '2025-01-15', 'Active'),

(25, 15, 'Manager', '2025-01-15', 'Active'),


-- =========================================================
-- 6. Pinnacle Legal Partners
-- client_product IDs: 16 MeetingMind, 17 DocumentIQ
-- users: 26-30
-- =========================================================

(26, 17, 'Attorney', '2025-09-01', 'Active'),

(27, 17, 'Legal Analyst', '2025-09-01', 'Active'),

(28, 16, 'Partner', '2025-09-01', 'Active'),
(28, 17, 'Partner', '2025-09-01', 'Active'),

(29, 17, 'Compliance User', '2025-09-01', 'Active'),

(30, 16, 'Admin', '2025-09-01', 'Active'),
(30, 17, 'Admin', '2025-09-01', 'Active'),


-- =========================================================
-- 7. NovaTech Solutions
-- client_product IDs: 18 CodePilot, 19 DocumentIQ, 20 MeetingMind
-- users: 31-35
-- =========================================================

(31, 18, 'Developer', '2025-01-01', 'Active'),
(31, 19, 'Developer', '2025-01-01', 'Active'),

(32, 18, 'Data Scientist', '2025-01-01', 'Active'),
(32, 19, 'Data Scientist', '2025-01-01', 'Active'),

(33, 18, 'ML Engineer', '2025-01-01', 'Active'),
(33, 19, 'ML Engineer', '2025-01-01', 'Active'),
(33, 20, 'ML Engineer', '2025-01-01', 'Active'),

(34, 20, 'Product Manager', '2025-01-01', 'Active'),

(35, 18, 'Developer', '2025-01-01', 'Active'),


-- =========================================================
-- 8. GreenGrid Energy
-- client_product IDs: 21 DocumentIQ, 22 MeetingMind, 23 SupportAI
-- users: 36-40
-- =========================================================

(36, 21, 'Analyst', '2025-01-01', 'Active'),
(36, 22, 'Analyst', '2025-01-01', 'Active'),

(37, 21, 'Manager', '2025-01-01', 'Active'),
(37, 22, 'Manager', '2025-01-01', 'Active'),

(38, 21, 'Developer', '2025-01-01', 'Active'),

(39, 23, 'Manager', '2025-01-01', 'Active'),

(40, 22, 'Researcher', '2025-01-01', 'Active'),
(40, 21, 'Researcher', '2025-01-01', 'Active'),


-- =========================================================
-- 9. UrbanBuild Infrastructure
-- client_product IDs: 24 SupportAI, 25 DocumentIQ
-- users: 41-45
-- =========================================================

(41, 24, 'Manager', '2025-02-15', 'Active'),
(41, 25, 'Manager', '2025-02-15', 'Active'),

(42, 25, 'Engineer', '2025-02-15', 'Active'),

(43, 25, 'Analyst', '2025-02-15', 'Active'),

(44, 24, 'Manager', '2025-02-15', 'Active'),

(45, 24, 'Technology Lead', '2025-02-15', 'Active'),
(45, 25, 'Technology Lead', '2025-02-15', 'Active'),


-- =========================================================
-- 10. EduSphere Network
-- client_product IDs: 26 MeetingMind, 27 DocumentIQ
-- users: 46-50
-- =========================================================

(46, 27, 'Coordinator', '2025-04-01', 'Active'),
(46, 26, 'Coordinator', '2025-04-01', 'Active'),

(47, 27, 'Content User', '2025-04-01', 'Active'),

(48, 27, 'Analyst', '2025-04-01', 'Active'),

(49, 26, 'Manager', '2025-04-01', 'Active'),

(50, 27, 'Developer', '2025-04-01', 'Active'),


-- =========================================================
-- 11. CloudBridge Telecom
-- client_product IDs: 28 CodePilot, 29 SupportAI, 30 DocumentIQ
-- users: 51-55
-- =========================================================

(51, 28, 'Engineer', '2025-01-01', 'Active'),

(52, 29, 'Manager', '2025-01-01', 'Active'),
(52, 30, 'Manager', '2025-01-01', 'Active'),

(53, 28, 'Developer', '2025-01-01', 'Active'),
(53, 30, 'Developer', '2025-01-01', 'Active'),

(54, 30, 'Analyst', '2025-01-01', 'Active'),

(55, 28, 'Admin', '2025-01-01', 'Active'),
(55, 29, 'Admin', '2025-01-01', 'Active'),


-- =========================================================
-- 12. PrimeAuto Mobility
-- client_product IDs: 31 CodePilot, 32 DocumentIQ, 33 MeetingMind
-- users: 56-60
-- =========================================================

(56, 31, 'Engineer', '2025-01-01', 'Active'),
(56, 32, 'Engineer', '2025-01-01', 'Active'),

(57, 31, 'Data Scientist', '2025-01-01', 'Active'),
(57, 32, 'Data Scientist', '2025-01-01', 'Active'),

(58, 31, 'Developer', '2025-01-01', 'Active'),

(59, 33, 'Manager', '2025-01-01', 'Active'),
(59, 32, 'Manager', '2025-01-01', 'Active'),

(60, 32, 'Analyst', '2025-01-01', 'Active'),


-- =========================================================
-- 13. HarborTrade Finance
-- client_product IDs: 34 FinanceGPT, 35 DocumentIQ, 36 MeetingMind
-- users: 61-65
-- =========================================================

(61, 34, 'Analyst', '2025-01-01', 'Active'),
(61, 35, 'Analyst', '2025-01-01', 'Active'),

(62, 34, 'Manager', '2025-01-01', 'Active'),
(62, 36, 'Manager', '2025-01-01', 'Active'),

(63, 35, 'Developer', '2025-01-01', 'Active'),

(64, 35, 'Compliance User', '2025-01-01', 'Active'),
(64, 36, 'Compliance User', '2025-01-01', 'Active'),

(65, 34, 'Analyst', '2025-01-01', 'Active'),


-- =========================================================
-- 14. LifeSpring Pharma
-- client_product IDs: 37 MedicalGPT, 38 DocumentIQ
-- users: 66-70
-- =========================================================

(66, 37, 'Researcher', '2025-02-01', 'Active'),
(66, 38, 'Researcher', '2025-02-01', 'Active'),

(67, 37, 'Clinical User', '2025-02-01', 'Active'),

(68, 38, 'Data Scientist', '2025-02-01', 'Active'),

(69, 37, 'Manager', '2025-02-01', 'Active'),
(69, 38, 'Manager', '2025-02-01', 'Active'),

(70, 38, 'Technology User', '2025-02-01', 'Active'),


-- =========================================================
-- 15. MarketPulse Commerce
-- client_product IDs: 39 RetailGPT, 40 SupportAI, 41 MeetingMind
-- users: 71-75
-- =========================================================

(71, 39, 'Analyst', '2025-01-01', 'Active'),
(71, 40, 'Analyst', '2025-01-01', 'Active'),

(72, 39, 'Manager', '2025-01-01', 'Active'),
(72, 40, 'Manager', '2025-01-01', 'Active'),

(73, 40, 'Developer', '2025-01-01', 'Active'),

(74, 41, 'Manager', '2025-01-01', 'Active'),
(74, 40, 'Manager', '2025-01-01', 'Active'),

(75, 39, 'Product Manager', '2025-01-01', 'Active'),
(75, 41, 'Product Manager', '2025-01-01', 'Active'),


-- =========================================================
-- 16. SecureNet Systems
-- client_product IDs: 42 CodePilot, 43 DocumentIQ
-- users: 76-80
-- =========================================================

(76, 42, 'Security Engineer', '2025-03-01', 'Active'),

(77, 42, 'Security Analyst', '2025-03-01', 'Active'),
(77, 43, 'Security Analyst', '2025-03-01', 'Active'),

(78, 42, 'Developer', '2025-03-01', 'Active'),

(79, 43, 'Analyst', '2025-03-01', 'Active'),

(80, 42, 'Admin', '2025-03-01', 'Active'),
(80, 43, 'Admin', '2025-03-01', 'Active'),


-- =========================================================
-- 17. GlobalFoods Corporation
-- client_product IDs: 44 RetailGPT, 45 SupportAI, 46 DocumentIQ
-- users: 81-85
-- =========================================================

(81, 44, 'Manager', '2025-01-01', 'Active'),
(81, 46, 'Manager', '2025-01-01', 'Active'),

(82, 44, 'Analyst', '2025-01-01', 'Active'),

(83, 46, 'Data Scientist', '2025-01-01', 'Active'),

(84, 45, 'Operations Manager', '2025-01-01', 'Active'),
(84, 46, 'Operations Manager', '2025-01-01', 'Active'),

(85, 44, 'Product Manager', '2025-01-01', 'Active'),
(85, 45, 'Product Manager', '2025-01-01', 'Active'),


-- =========================================================
-- 18. Skyline Travel Group
-- client_product IDs: 47 SupportAI, 48 MeetingMind
-- users: 86-90
-- =========================================================

(86, 47, 'Manager', '2025-05-01', 'Active'),
(86, 48, 'Manager', '2025-05-01', 'Active'),

(87, 47, 'Analyst', '2025-05-01', 'Active'),

(88, 48, 'Technology Lead', '2025-05-01', 'Active'),

(89, 47, 'Manager', '2025-05-01', 'Active'),

(90, 47, 'Analyst', '2025-05-01', 'Active'),
(90, 48, 'Analyst', '2025-05-01', 'Active'),


-- =========================================================
-- 19. BrightWorks Media
-- client_product IDs: 49 MeetingMind, 50 SupportAI
-- users: 91-95
-- =========================================================

(91, 49, 'Content User', '2025-02-01', 'Active'),

(92, 50, 'Marketing Manager', '2025-02-01', 'Active'),
(92, 49, 'Marketing Manager', '2025-02-01', 'Active'),

(93, 50, 'Analyst', '2025-02-01', 'Active'),

(94, 49, 'Product Manager', '2025-02-01', 'Active'),

(95, 50, 'Developer', '2025-02-01', 'Active'),
(95, 49, 'Developer', '2025-02-01', 'Active'),


-- =========================================================
-- 20. Atlas Consulting Group
-- client_product IDs: 51 DocumentIQ, 52 MeetingMind, 53 SupportAI
-- users: 96-100
-- =========================================================

(96, 51, 'Consultant', '2025-01-01', 'Active'),
(96, 52, 'Consultant', '2025-01-01', 'Active'),

(97, 51, 'Analyst', '2025-01-01', 'Active'),

(98, 52, 'Technology Consultant', '2025-01-01', 'Active'),

(99, 53, 'Manager', '2025-01-01', 'Active'),

(100, 51, 'Data Consultant', '2025-01-01', 'Active'),
(100, 52, 'Data Consultant', '2025-01-01', 'Active');

DELIMITER $$

CREATE PROCEDURE generate_api_requests()
BEGIN

    DECLARE i INT DEFAULT 0;

    DECLARE v_user_id INT;
    DECLARE v_client_product_id INT;
    DECLARE v_model_id INT;
    DECLARE v_region_id INT;

    DECLARE v_request_time DATETIME;
    DECLARE v_prompt_tokens INT;
    DECLARE v_completion_tokens INT;
    DECLARE v_latency INT;
    DECLARE v_status VARCHAR(20);
    DECLARE v_temperature DECIMAL(3,2);

    WHILE i < 50000 DO

        /*
        Select a valid user-product combination.
        This guarantees that the user actually has
        permission to use the selected product.
        */

        SELECT
            user_id,
            client_product_id
        INTO
            v_user_id,
            v_client_product_id
        FROM user_product_access
        WHERE status = 'Active'
        ORDER BY RAND()
        LIMIT 1;


        /*
        Select an AI model.
        */

        SELECT model_id
        INTO v_model_id
        FROM models
        WHERE status = 'Active'
        ORDER BY RAND()
        LIMIT 1;


        /*
        Select an active region.
        */

        SELECT region_id
        INTO v_region_id
        FROM regions
        WHERE status = 'Active'
        ORDER BY RAND()
        LIMIT 1;


        /*
        Generate request date/time.

        Date range:
        2025-01-01 → 2025-12-31
        */

        SET v_request_time =
            TIMESTAMP(
                '2025-01-01'
            )
            +
            INTERVAL FLOOR(
                RAND() * 365 * 24 * 60 * 60
            ) SECOND;


        /*
        Generate input tokens.

        Most requests are relatively small,
        but some enterprise requests are large.
        */

        SET v_prompt_tokens =
            CASE
                WHEN RAND() < 0.70
                    THEN FLOOR(500 + RAND() * 5000)

                WHEN RAND() < 0.95
                    THEN FLOOR(5000 + RAND() * 15000)

                ELSE
                    FLOOR(15000 + RAND() * 50000)
            END;


        /*
        Generate output tokens.
        */

        SET v_completion_tokens =
            CASE
                WHEN RAND() < 0.75
                    THEN FLOOR(200 + RAND() * 2500)

                WHEN RAND() < 0.95
                    THEN FLOOR(2500 + RAND() * 7500)

                ELSE
                    FLOOR(10000 + RAND() * 20000)
            END;


        /*
        Generate latency.

        Most requests are fast,
        some are slow.
        */

        SET v_latency =
            CASE
                WHEN RAND() < 0.80
                    THEN FLOOR(200 + RAND() * 1200)

                WHEN RAND() < 0.97
                    THEN FLOOR(1200 + RAND() * 3000)

                ELSE
                    FLOOR(3000 + RAND() * 7000)
            END;


        /*
        Generate request status.

        Approximately:
        93% successful
        3% failed
        2% timeout
        2% rate limited
        */

        SET v_status =
            CASE
                WHEN RAND() < 0.93
                    THEN 'Success'

                WHEN RAND() < 0.96
                    THEN 'Failed'

                WHEN RAND() < 0.98
                    THEN 'Timeout'

                ELSE
                    'Rate Limited'
            END;


        /*
        Generate temperature.
        */

        SET v_temperature =
            ROUND(
                0.1 + RAND() * 0.9,
                2
            );


        /*
        Insert request.
        */

        INSERT INTO api_requests
        (
            request_time,
            user_id,
            client_product_id,
            model_id,
            region_id,
            prompt_tokens,
            completion_tokens,
            latency_ms,
            status,
            temperature
        )
        VALUES
        (
            v_request_time,
            v_user_id,
            v_client_product_id,
            v_model_id,
            v_region_id,
            v_prompt_tokens,
            v_completion_tokens,
            v_latency,
            v_status,
            v_temperature
        );


        SET i = i + 1;

    END WHILE;

END$$

DELIMITER ;

CALL generate_api_requests();

INSERT INTO costs
(
    request_id,
    input_cost,
    output_cost,
    total_cost,
    currency,
    billing_month
)
SELECT
    ar.request_id,

    ROUND(
        ar.prompt_tokens * m.input_token_price,
        8
    ) AS input_cost,

    ROUND(
        ar.completion_tokens * m.output_token_price,
        8
    ) AS output_cost,

    ROUND(
        (ar.prompt_tokens * m.input_token_price)
        +
        (ar.completion_tokens * m.output_token_price),
        8
    ) AS total_cost,

    'USD',

    DATE_FORMAT(
        ar.request_time,
        '%Y-%m-01'
    )

FROM api_requests ar
JOIN models m
    ON ar.model_id = m.model_id;

INSERT INTO feedback
(
    request_id,
    rating,
    comment,
    submitted_at
)
SELECT
    ar.request_id,

    CASE
        WHEN RAND() < 0.40 THEN 5
        WHEN RAND() < 0.70 THEN 4
        WHEN RAND() < 0.85 THEN 3
        WHEN RAND() < 0.95 THEN 2
        ELSE 1
    END AS rating,

    CASE
        WHEN RAND() < 0.40 THEN
            'Very helpful response'
            
        WHEN RAND() < 0.70 THEN
            'Good response and mostly accurate'
            
        WHEN RAND() < 0.85 THEN
            'Useful but could be improved'
            
        WHEN RAND() < 0.95 THEN
            'Response was not very helpful'
            
        ELSE
            'Poor response and needs improvement'
    END AS comment,

    ar.request_time
    + INTERVAL FLOOR(RAND() * 86400) SECOND

FROM api_requests ar

WHERE RAND() < 0.35;

INSERT INTO alerts
(
    request_id,
    alert_type,
    severity,
    resolved,
    created_at,
    resolved_at
)
SELECT
    ar.request_id,

    CASE
        WHEN ar.status = 'Timeout'
            THEN 'REQUEST_TIMEOUT'

        WHEN ar.status = 'Failed'
            THEN 'REQUEST_FAILURE'

        WHEN ar.latency_ms > 4000
            THEN 'HIGH_LATENCY'

        WHEN ar.prompt_tokens + ar.completion_tokens > 30000
            THEN 'HIGH_TOKEN_USAGE'
    END AS alert_type,

    CASE
        WHEN ar.status = 'Timeout'
             AND ar.latency_ms > 6000
            THEN 'Critical'

        WHEN ar.status = 'Failed'
            THEN 'High'

        WHEN ar.latency_ms > 6000
            THEN 'High'

        WHEN ar.latency_ms > 4000
            THEN 'Medium'

        WHEN ar.prompt_tokens + ar.completion_tokens > 50000
            THEN 'High'

        ELSE 'Low'
    END AS severity,

    /*
    Some alerts have already been resolved.
    */

    CASE
        WHEN RAND() < 0.65 THEN 1
        ELSE 0
    END AS resolved,

    ar.request_time AS created_at,

    NULL AS resolved_at

FROM api_requests ar

WHERE
       ar.status IN ('Failed', 'Timeout')
    OR ar.latency_ms > 4000
    OR ar.prompt_tokens + ar.completion_tokens > 30000;
    
UPDATE alerts
SET resolved_at =
    created_at
    + INTERVAL FLOOR(5 + RAND() * 240) MINUTE
WHERE resolved = 1
  AND alert_id > 0;
  
  SELECT
    alert_id,
    alert_type,
    severity,
    resolved,
    created_at,
    resolved_at
FROM alerts
WHERE resolved = 1
LIMIT 10;

SELECT
    COUNT(*) AS total_alerts,
    SUM(resolved = 1) AS resolved_alerts,
    SUM(resolved = 0) AS unresolved_alerts
FROM alerts;

use ai_saas_intelligence;
desc subscriptions;
generate_api_requests