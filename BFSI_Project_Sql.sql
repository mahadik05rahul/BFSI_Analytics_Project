use bfsi_project;
show tables;

select * from customers;
select * from loans;
select * from transactions;
select * from policies;
select * from claims;

select count(*) from customers;
select count(*) from loans;
select count(*) from transactions;
select count(*) from policies;
select count(*) from claims;

describe customers;
describe loans;
describe transactions;
describe policies;
describe claims;

-- checking count
select customer_id,count(*)
from customers
group by customer_id
having count(*)>1;

select loan_id,count(*)
from loans
group by loan_id
having count(*)>1;

select policy_id,count(*)
from policies
group by policy_id
having count(*)>1;

select claim_id,count(*)
from claims
group by claim_id
having count(*)>1;

select transaction_id,count(*)
from transactions
group by transaction_id
having count(*)>1;

-- null value detection

select count(*) as Total_Records,
sum(customer_id is null) as Missing_id,
sum(age is null) as Missing_age,
sum(monthly_income is null) as Missing_income,
sum(city is null) as Missing_city
from customers;

select count(*) as Total_Records,
sum(loan_amount is null) as Missing_amount,
sum(credit_score is null) as Missing_score,
sum(interest_rate is null) as Missing_interest,
sum(loan_status is null) as Missing_status
from loans;

select count(*) as Total_Records,
sum(transaction_amount is null) as Missing_amount,
sum(transaction_type is null) as Missing_type,
sum(channel is null) as Missing_channel,
sum(fraud_flag is null) as Missing_fraud_flag
from transactions;

select count(*) as Total_Records,
sum(policy_type is null) as Missing_type,
sum(premium_amount is null) as Missing_premium,
sum(policy_status is null) as Missing_status
from policies; 

select count(*) as Total_Records,
sum(claim_amount is null) as Missing_amount,
sum(claim_status is null) as Missing_status,
sum(policy_id is null) as Missing_policy_id
from claims;

-- invalid customers age and income
select * from customers where age<18 or age>100 or monthly_income <=0;

-- invalid laon information 
select *  from loans where loan_amount<=0
or credit_score not between 300 and 850
or debt_to_income_ratio not between 0 and 1;

-- negative transactions amount
select * from transactions where transaction_amount<0;

-- invalid insurance premium
select * from policies 
where premium_amount<=0
or sum_insured<=0;

-- invalid claim amount
select * from claims where claim_amount<=0;

-- umatched customer id in loans
select 1.customer_id
from loans 1 
left join customers c
on  1.customer_id = c.customer_id 
where c.customer_is is null;

-- customer overview 
-- 1. Total no. of customers 
select count(*) as Total_customers
from customers;

-- 2. Customer by gender 
select gender,count(*) as Total_customers
from customers
group by gender;

-- 3.Customers by city
select city,count(*) as Total_customers
from customers
group by city
order by total_customers desc;

-- 4.Customers by employment type
select employment_type,count(*) as Total_customers
from customers
group by employment_type;

-- 5.Customers by customer segment 
select customer_segment,count(*) as Total_customers
from customers
group by customer_segment;

-- Customer churn analysis
-- 1.Total churned customers
select count(*) as Churned_customers
from customers
where churned = 1;

-- 2.Active customer
select count(*) as Active_customers
from customers
where churned = 0;

-- 3.Overall churn rate(%)
select round(sum(case when churned = 1 then 1 else 0 end)
* 100.0/count(*),2) as churn_rate_percentage
from customers;

-- 4. Churn by  customer segemnet 
select customer_segment,count(*) as Total_customers,
sum(churned) as Churned_customers
from customers
group by customer_segment;

-- 5.Churn by digital activity 
select digital_active,
count(*) as Total_customers,
sum(churned) as Churned_customers
 from customers
 group by digital_active;
 
 -- Credit risk analyze
 -- Loan Overview
 select count(*) as Total_Loans
 from Loans;
 
 -- Total Loan amount
 select round(sum(loan_amount),2) as Total_loan_amount
 from loans;
 
 -- Loans by loans type
 select loan_type,count(*) as Total_loans
 from loans 
 group by loan_type
 order by Total_loans desc;
 
 -- Loan by loan status
 select loan_status,count(*) as Total_loans
 from loans 
 group by loan_status;
 
-- Loans by risk band
select risk_band,count(*) as total_loans
from loans
group by risk_band order by risk_band desc;

-- Loan default analyze
select count(*) as Defaulted_loans
from loans
where default_flag = 1;

-- Overall loan default rate
select round(sum(default_flag)* 100.0/count(*),2)
as Default_rate_Percentage
from loans;

-- Default rate by risk band 
select risk_band,count(*) as Total_loans,
sum(default_flag) as Defaluted_loans,
round(avg(default_flag)* 100.0,2) as Default_rate
from loans
group by risk_band order by Default_rate desc;

-- Default rate by loan type
select loan_type,count(*) as Total_loans,
sum(default_flag) as Defaluted_loans,
round(avg(default_flag)* 100.0,2) as Default_rate
from loans
group by loan_type order by Default_rate desc;

-- Default rate by credit score
select case when credit_score < 600 then 'Low Credit Score'
when Credit_Score between 600 and 699 then 'Medium Credit Score'
else 'High Credit Score'
end as Credit_Category,
count(*) as Total_loans,
sum(default_flag) as Defaulted_loans,
round(avg(default_flag) * 100,2) as Defaulted_Rate
from loans 
group by Credit_Category order by Defaulted_Rate desc;

-- Transcations overview
-- 1.Total transactions
select count(*) as Total_transactions
from transactions;

-- 2.Total transaction value
select round(sum(transaction_amount),2)
as Total_transactions_value
from transactions;

-- 3.Transactions by type
select Transaction_type,count(*) as Total_transactions
from transactions group by Transaction_type; 

-- 4.Transcations by channel
select Channel,count(*) as Total_transactions
from transactions group by Channel;

-- 5.Transactions Status 
select transaction_status,count(*) as Total_transactions
from transactions group by transaction_status order by total_transactions desc;

-- Fraud detection analysis
-- 1.Total flagged fraud transactions
select count(*) as Fraud_transactions
from transactions where fraud_flag = 1;

-- 2.Overall Fraud rate(%)
select round(avg(fraud_flag) * 100,2) as Fraud_rate_percentage
from transactions;

-- 3.Fraud by transactions channel
select channel,count(*) as Total_transactions,
sum(fraud_flag) as fraud_transactions
from transactions
group by channel order by fraud_transactions desc;

-- 4.Fraud by transactions type
select transaction_type,count(*) as Total_transactions,
sum(fraud_flag) as fraud_transactions
from transactions
group by transaction_type order by fraud_transactions desc;

-- 5.Fraud by merchant category 
select merchant_category,
count(*) as Total_transactions,
sum(fraud_flag) as Fraud_transactions
from transactions
group by merchant_category
order by fraud_transactions desc;

-- Insurance Performance analysis
-- 1.Total insurance policies
select count(*) as Total_policies
from  policies;

-- 2.Policies by type
select policy_type,count(*) as Total_policies
from  policies
group by policy_type;

-- 3.Policies by Status
select policy_status,count(*) as Total_policies
from  policies
group by policy_status;

-- 4.Total premium collected
select round(sum(premium_amount),2) as Total_premium
from policies;

-- 5.Claim by status
select claim_status,count(*) as Total_claims
from claims 
group by claim_status;

-- 6.Total claim amount
select round(sum(claim_amount),2) as Total_claim_amount
from claims;

-- Insurance claims analyze
-- 1.Claims approval rate(%)
select round(sum(case when claim_status = 'Approved' then 
1 else 0 end) * 100.0/count(*),2) as claim_approval_rate
from claims;

-- 2.Suspected insurance fraud
select count(*) as Suspected_fraud_claims
from claims
where fraud_suspected = 1;

-- 3.Claims by policy type
select p.policy_type,count(c.claim_id) as Total_claims,
round(sum(c.claim_amount),2) as Total_claim_amount
from policies p join claims c on 
p.policy_id = c.policy_id 
group by p.policy_type
order by total_claim_amount desc;

-- Record Counts 
select 'Customers' as Table_Name,
count(*) as Total_rows from customers
union all 
select 'Loans',count(*) from loans 
union all 
select 'Transactions',count(*) from transactions
union all 
select 'Policies',count(*) from policies
union all
select 'Claims',count(*) from claims;

