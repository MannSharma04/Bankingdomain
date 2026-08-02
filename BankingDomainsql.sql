create database BankingDomain;
use BankingDomain;
select * from BankingDomain limit 10;

# 1 find the top 10 customers with the highest risk score using loans ,credit card balance and deposits..

SELECT
    `Name`,
    `Bank Loans`,
    `Credit Card Balance`,
    `Bank Deposits`,
    round((`Bank Loans` + `Credit Card Balance`) / NULLIF(`Bank Deposits`, 0),2) AS risk_score
FROM BankingDomain
ORDER BY risk_score DESC
LIMIT 10;

# 2 Rank customers by estimated income within each occupation and return the top 3 from every occupation..

SELECT *
FROM (
    SELECT
        distinct(`Client ID`),
        `Name`,
        `Occupation`,
        `Estimated Income`,
        DENSE_RANK() OVER (
            PARTITION BY `Occupation`
            ORDER BY `Estimated Income` DESC
        ) AS rnk
    FROM BankingDomain
) AS t
WHERE rnk <= 3
ORDER BY `Occupation`;

# 3 calculate the average number of banking products used by each loyalty classification. 


SELECT
    `Loyalty Classification`,
    Round(AVG(
        (`Bank Loans` > 0) +
        (`Bank Deposits` > 0) +
        (`Checking Accounts` > 0) +
        (`Saving Accounts` > 0) +
        (`Foreign Currency Account` > 0) +
        (`Business Lending` > 0) +
        (`Amount of Credit Cards` > 0)
    ),2) AS avg_products_used
FROM BankingDomain
GROUP BY `Loyalty Classification`
ORDER BY avg_products_used DESC;

# 4 find the top 5 nationalities with the highest average financial risk and lowest deposit ratio.
select * from BankingDomain limit 10;

SELECT 
    `Nationality`,
    AVG(`Bank Deposits` / NULLIF(`Bank Loans`, 0)) AS deposit_ratio,
    AVG(`Risk Weighting`) AS avg_risk
FROM
    BankingDomain
GROUP BY `Nationality`
ORDER BY avg_risk DESC, deposit_ratio ASC
LIMIT 5;


# 5 find the customers have the highest loan dependency ratio.

SELECT distinct(`Client ID`), `Name`,
       `Bank Loans` / (`Bank Loans` + `Bank Deposits` + `Checking Accounts` + `Saving Accounts`
             + `Foreign Currency Account` + `Superannuation Savings`) AS LDR
FROM BankingDomain
ORDER BY LDR DESC
LIMIT 1;

# 6 find customers whose income is above their occupation 's average income......

SELECT distinct(`Client ID`), `Name`, `Occupation`, `Estimated Income`,
       AVG(`Estimated Income`) OVER (PARTITION BY `Occupation`) AS Occ_Avg_Income,
       `Estimated Income` > AVG(`Estimated Income`) OVER (PARTITION BY `Occupation`) AS income_above_avg
FROM BankingDomain
ORDER BY `Occupation`, `Estimated Income` DESC;

