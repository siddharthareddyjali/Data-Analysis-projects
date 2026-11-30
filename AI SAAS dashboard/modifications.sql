use ai_saas_intelligence;

CREATE TABLE costs_backup AS
SELECT * FROM costs;

UPDATE costs
CROSS JOIN (
    SELECT
        101250.00 / SUM(total_cost) AS factor
    FROM costs
) x
SET
    input_cost  = input_cost * x.factor,
    output_cost = output_cost * x.factor,
    total_cost  = total_cost * x.factor;
    
SELECT
    SUM(input_cost) AS input_cost,
    SUM(output_cost) AS output_cost,
    SUM(total_cost) AS total_cost,
    SUM(input_cost + output_cost) AS calculated_total
FROM costs;