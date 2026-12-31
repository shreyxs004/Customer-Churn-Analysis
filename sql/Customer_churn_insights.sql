create database customer_churn;
select * from customer_churn_data;
alter table customer_churn_data
drop column TenureDroup;

#overall Churn

select count(*) as total_customer,
sum(Churn='Yes') as churned_customer,
round(avg(Churn='Yes')*100,2) as churn_rate,
round(sum(case when Churn='Yes' then MonthlyCharges else 0 end),2) as lost_monthly_revenue
from customer_churn_data;

#Chrun by contract

select Contract,
count(*) as total_customers,
sum(Churn='Yes')as churned_customers,
round(avg(Churn='Yes')*100,2) as churn_rate,
round(sum(case when Churn='Yes' then MonthlyCharges else 0 end),2) as lost_monthly_revenue
from customer_churn_data
group by Contract
order by churn_rate desc;

#Churn by TenureGroup

select TenureGroup,
count(*)as total_customer,
sum(Churn='Yes')as churned_customer,
round(avg(churn='Yes')*100,2) as churn_rate,
round(sum(case when churn='Yes' then MonthlyCharges else 0 end),2) as lost_monthly_revenue
from customer_churn_data
group by TenureGroup;

#High risk segemnts

select
InternetService,
TechSupport,
OnlineSecurity,
count(*) as total_customers,
round(avg(Churn = 'Yes') * 100, 2) as churn_rate
from customer_churn_data
group by InternetService, TechSupport, OnlineSecurity
having count(*) >= 100
order by churn_rate desc;

#churn by paymentmethod & autopay

select PaymentMethod,
case when PaymentMethod like '%automatic%' then 'Yes' else 'No' end as autopay,
count(*) as total_customers,
round(avg(Churn='Yes')*100,2)as churn_rate
from customer_churn_data
group by PaymentMethod,autopay
order by churn_rate desc;


