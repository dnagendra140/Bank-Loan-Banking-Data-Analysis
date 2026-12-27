create database loan_project;
use loan_project;

CREATE TABLE project_data (
    account_id BIGINT,
    client_id BIGINT,
    state_name VARCHAR(100),
    branch_name VARCHAR(150),
    religion VARCHAR(100),
    product_code VARCHAR(50),
    product_id VARCHAR(50),
    purpose_category VARCHAR(100),
    grade VARCHAR(10),
    loan_status VARCHAR(50),
    age INT,
    verification_status VARCHAR(50),
    is_delinquent_loan VARCHAR(10),
    is_default_loan VARCHAR(10),
    disbursement_date DATE,
    term INT,
    funded_amount DECIMAL(15,2),
    total_pymnt DECIMAL(15,2),
    total_rec_int DECIMAL(15,2),
    total_fees DECIMAL(15,2),
    total_revenue DECIMAL(15,2),
    delinquent_count INT,
    default_loan INT
);

select*from project_data;

SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Cleaned Loan Data.csv'
INTO TABLE project_data
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    account_id,
    client_id,
    state_name,
    branch_name,
    religion,
    product_code,
    product_id,
    purpose_category,
    grade,
    loan_status,
    age,
    verification_status,
    is_delinquent_loan,
    is_default_loan,
    @disbursement_date,
    term,
    funded_amount,
    total_pymnt,
    total_rec_int,
    total_fees,
    total_revenue,
    delinquent_count,
    default_loan
)
SET disbursement_date = STR_TO_DATE(@disbursement_date, '%Y-%m-%d');

alter table project_data
modify column account_id varchar(50);

alter table project_data
modify column client_id varchar(50);

alter table project_data
modify column age varchar(50);

select*from project_data limit 10;

select count(*) from project_data;

truncate table project_data;

select count(*) as total_records
from project_data;

select account_id, funded_amount from project_data limit 10;

# Q-1 - TOTAL LOAN AMOUNT FUNDED
select round(sum(funded_amount) / 1000000, 2) as total_loan_funded_million
from loan_project.project_data;

# Q-2 - TOTAL LOANS
select count(*) as Total_Loans
from loan_project.project_data;

# Q-3 - TOTAL COLLECTION
select round(sum(total_pymnt) / 1000000, 2) as total_collection_million
from loan_project.project_data;

# Q-4 - TOTAL INTEREST
select round(sum(total_rec_int) / 1000000, 2) as total_interest_million
from loan_project.project_data;

# Q-5 - BRANCH-WISE PERFORMANCE
select
    branch_name,
    count(*) as total_loans,
    round(sum(total_rec_int) / 1000000, 2) as total_interest_million,
    round(sum(total_fees) / 1000000, 2) as total_fees_million,
    round(sum(total_revenue) / 1000000, 2) as total_revenue_million
from loan_project.project_data
group by branch_name
order by total_revenue_million desc;

# Q-6 - STATE-WISE LOAN
select state_name,count(*) as total_loans
from loan_project.project_data
group by state_name
order by total_loans desc limit 10;

# Q-7 - RELIGION-WISE LOAN
select religion,count(*) as total_loans
from loan_project.project_data
group by religion
order by total_loans desc;

# Q-8 - PRODUCT GROUP-WISE LOAN
select purpose_category,count(*) as total_loans,
sum(funded_amount) as total_funded
from loan_project.project_data
group by purpose_category
order by total_loans desc limit 10;

# Q-9 - Disbursement Trend (BY YEAR)
select year(disbursement_date) as disb_year,
count(*) as total_loans,
sum(funded_amount) as total_funded
from banking_data.loan_data
group by year(disbursement_date)
order by disb_year;

# Q-10 - GRADE-WISE LOAN 
select grade,count(*) as total_loans
from loan_project.project_data
group by grade
order by grade;

# Q-11 - DEFAULT LOAN COUNT
select count(*) as default_loan_count
from loan_project.project_data
where is_default_loan = 'y';

# Q-12 - DELINQUENT CLIENT COUNT
select count(distinct client_id) as delinquent_client_count
from loan_project.project_data
where is_delinquent_loan = 'y';

# Q-13 - DELINQUENT LOAN RATE ( % )
select round(sum(delinquent_count) * 100 / count(*), 2 ) as delinquent_rate
from project_data;

# Q-14 - DEFAULT LOAN RATE ( % )
select round(sum(default_loan) * 100.0 / count(*), 2) as default_loan_rate
from project_data;

# Q-15 - LOAN STATUS-WISE LOAN
select loan_status,count(*) as total_loans
from project_data
group by loan_status
order by total_loans desc;

# Q-16 - AGE GROUP-WISE LOAN
select age,count(*) as total_loans
from project_data
group by age
order by total_loans desc;

# Q-17 - LOAN MATURITY
select term,count(*) as total_loans
from project_data
group by term
order by total_loans desc;

# Q-18 - NOT VERIFIED LOANS
select count(*) as no_verified_loans
from project_data
where verification_status = 'Not Verified';