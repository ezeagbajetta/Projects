Alter Table telecom_energy
 Add Column tower_id varchar(50),
Add column date date,
Add column city varchar(50),
Add column power_source varchar(50),
Add column daily_consumption_kwh decimal(10,2),
Add column cost_per_kwh_ngn decimal(10,2),
Add column total_cost_ngn decimal(10,2),
Add column grid_availability_hours int,
Add column generator_runtime_hours int,
Add column solar_generation_kwh decimal(10,2),
Add column fuel_consumed_liters decimal(10,2),
Add column carbon_emissions_kg decimal(10,2),
Add column solar_percent_contribution decimal(10,2),
Add column Grid_percent_Availability decimal(10,2),
Add column high_cost_flag varchar(50),
Add column cost_per_litre_1 decimal(10,2),
Add column diesel_cost_1 decimal(10,2);

SELECT * FROM telecom_energy;

Alter Table telecom_energy
Alter column daily_consumption_kwh TYPE decimal(10,2),
Alter column cost_per_kwh_ngn TYPE decimal(10,2),
Alter column total_cost_ngn TYPE decimal(10,2),
Alter column solar_generation_kwh TYPE decimal(10,2),
Alter column fuel_consumed_liters TYPE decimal(10,2),
Alter column carbon_emissions_kg TYPE decimal(10,2),
Alter column solar_percent_contribution TYPE decimal(10,2),
Alter column Grid_percent_Availability TYPE decimal(10,2),
Alter column cost_per_litre_1 TYPE decimal(10,2),
Alter column diesel_cost_1 TYPE decimal(10,2);

--Energy Cost Per Site
SELECT tower_id,
 SUM(total_cost_ngn) AS
 annual_cost
 FROM telecom_energy
 GROUP BY tower_id
 ORDER BY annual_cost DESC;
 
--Diesel vs Solar Usage
 SELECT tower_id,
 SUM(fuel_consumed_liters) AS diesel_used,
 SUM(solar_generation_kwh) AS solar_generated
 FROM telecom_energy
 GROUP BY tower_id;
--High-Cost Outliers
SELECT tower_id, cost_per_kwh_ngn
FROM telecom_energy
WHERE cost_per_kwh_ngn > (SELECT AVG(cost_per_kwh_ngn) 
FROM telecom_energy);
--Grid Availability Impact on Cost
SELECT grid_availability_hours,
      AVG(cost_per_kwh_ngn) AS
	  avg_cost 
	  FROM telecom_energy
	  GROUP BY grid_availability_hours
	  ORDER BY grid_availability_hours;
	  
--Monthly Energy Demand (Time Series)
SELECT TO_CHAR(date, 'YYYY-Month')
AS month,
       SUM(daily_consumption_kwh) AS 
	   monthly_energy
	   FROM telecom_energy
	   GROUP BY TO_CHAR(date, 'YYYY-Month')
	   ORDER BY month;
	   

-- Energy cost by site
SELECT tower_id AS site_id,
SUM(total_cost_ngn) AS
total_cost_gbp
FROM telecom_energy
GROUP BY tower_id
ORDER BY total_cost_gbp DESC;

--Grid availability vs cost
SELECT 
 CASE 
   WHEN grid_availability_hours < 8 THEN 'Low Grid'
   WHEN grid_availability_hours BETWEEN 8 AND 16 THEN 'Medium Grid'
   ELSE 'High Grid'
   END AS grid_category,
   AVG(cost_per_kwh_ngn) AS avg_cost
   FROM telecom_energy
   GROUP BY grid_category;