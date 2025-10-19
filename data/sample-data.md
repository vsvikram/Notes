# LOS Sample Data - Salesforce Sales Cloud

## Overview
This document provides sample data for the Loan Origination System demo. The data is designed to showcase realistic loan scenarios and demonstrate the system's capabilities across different loan types, borrower profiles, and application statuses.

## Sample Loan Products

### 1. Conventional 30-Year Fixed
```csv
Product_Name__c,Product_Code__c,Product_Type__c,Interest_Rate_Type__c,Min_Loan_Amount__c,Max_Loan_Amount__c,Min_Credit_Score__c,Max_LTV__c,Max_DTI__c,Min_Term__c,Max_Term__c,Interest_Rate__c,Points__c,Origination_Fee__c,Processing_Fee__c,Underwriting_Fee__c,Appraisal_Fee__c,Title_Fee__c,Recording_Fee__c,Active__c
Conventional 30-Year Fixed,CONV30,Conventional,Fixed,50000,2000000,620,95,43,180,360,6.5,0,1500,500,800,600,400,200,TRUE
```

### 2. FHA 30-Year Fixed
```csv
Product_Name__c,Product_Code__c,Product_Type__c,Interest_Rate_Type__c,Min_Loan_Amount__c,Max_Loan_Amount__c,Min_Credit_Score__c,Max_LTV__c,Max_DTI__c,Min_Term__c,Max_Term__c,Interest_Rate__c,Points__c,Origination_Fee__c,Processing_Fee__c,Underwriting_Fee__c,Appraisal_Fee__c,Title_Fee__c,Recording_Fee__c,Active__c
FHA 30-Year Fixed,FHA30,FHA,Fixed,50000,1000000,580,96.5,50,180,360,6.25,0,1200,400,600,500,350,150,TRUE
```

### 3. VA 30-Year Fixed
```csv
Product_Name__c,Product_Code__c,Product_Type__c,Interest_Rate_Type__c,Min_Loan_Amount__c,Max_Loan_Amount__c,Min_Credit_Score__c,Max_LTV__c,Max_DTI__c,Min_Term__c,Max_Term__c,Interest_Rate__c,Points__c,Origination_Fee__c,Processing_Fee__c,Underwriting_Fee__c,Appraisal_Fee__c,Title_Fee__c,Recording_Fee__c,Active__c
VA 30-Year Fixed,VA30,VA,Fixed,50000,1500000,600,100,50,180,360,6.0,0,1000,300,500,400,300,100,TRUE
```

### 4. Jumbo 30-Year Fixed
```csv
Product_Name__c,Product_Code__c,Product_Type__c,Interest_Rate_Type__c,Min_Loan_Amount__c,Max_Loan_Amount__c,Min_Credit_Score__c,Max_LTV__c,Max_DTI__c,Min_Term__c,Max_Term__c,Interest_Rate__c,Points__c,Origination_Fee__c,Processing_Fee__c,Underwriting_Fee__c,Appraisal_Fee__c,Title_Fee__c,Recording_Fee__c,Active__c
Jumbo 30-Year Fixed,JUMBO30,Jumbo,Fixed,1000000,5000000,700,90,40,180,360,6.75,0,2500,1000,1500,800,600,300,TRUE
```

## Sample Borrowers

### 1. John Smith (Primary Borrower)
```csv
First_Name__c,Last_Name__c,Middle_Name__c,Date_of_Birth__c,Email__c,Phone__c,Address__c,City__c,State__c,Zip_Code__c,Employment_Status__c,Employer__c,Job_Title__c,Annual_Income__c,Monthly_Income__c,Employment_Length__c,Credit_Score__c,Credit_Score_Date__c,Marital_Status__c,Dependents__c,Bankruptcy__c,Foreclosure__c
John,Smith,Michael,1985-03-15,john.smith@email.com,555-0101,123 Main St,Anytown,CA,90210,Employed,Tech Corp,Software Engineer,120000,10000,5,750,2024-01-15,Married,2,FALSE,FALSE
```

### 2. Sarah Smith (Co-Borrower)
```csv
First_Name__c,Last_Name__c,Middle_Name__c,Date_of_Birth__c,Email__c,Phone__c,Address__c,City__c,State__c,Zip_Code__c,Employment_Status__c,Employer__c,Job_Title__c,Annual_Income__c,Monthly_Income__c,Employment_Length__c,Credit_Score__c,Credit_Score_Date__c,Marital_Status__c,Dependents__c,Bankruptcy__c,Foreclosure__c
Sarah,Smith,Jennifer,1987-07-22,sarah.smith@email.com,555-0102,123 Main St,Anytown,CA,90210,Employed,Marketing Inc,Marketing Manager,95000,7917,3,720,2024-01-15,Married,2,FALSE,FALSE
```

### 3. Robert Johnson (Single Borrower)
```csv
First_Name__c,Last_Name__c,Middle_Name__c,Date_of_Birth__c,Email__c,Phone__c,Address__c,City__c,State__c,Zip_Code__c,Employment_Status__c,Employer__c,Job_Title__c,Annual_Income__c,Monthly_Income__c,Employment_Length__c,Credit_Score__c,Credit_Score_Date__c,Marital_Status__c,Dependents__c,Bankruptcy__c,Foreclosure__c
Robert,Johnson,David,1990-11-08,robert.johnson@email.com,555-0103,456 Oak Ave,Springfield,IL,62701,Employed,Manufacturing Co,Production Manager,85000,7083,7,680,2024-01-10,Single,0,FALSE,FALSE
```

### 4. Maria Garcia (First-Time Buyer)
```csv
First_Name__c,Last_Name__c,Middle_Name__c,Date_of_Birth__c,Email__c,Phone__c,Address__c,City__c,State__c,Zip_Code__c,Employment_Status__c,Employer__c,Job_Title__c,Annual_Income__c,Monthly_Income__c,Employment_Length__c,Credit_Score__c,Credit_Score_Date__c,Marital_Status__c,Dependents__c,Bankruptcy__c,Foreclosure__c
Maria,Garcia,Carmen,1992-04-12,maria.garcia@email.com,555-0104,789 Pine St,Austin,TX,78701,Employed,Healthcare Systems,Nurse,70000,5833,2,650,2024-01-12,Single,0,FALSE,FALSE
```

### 5. David Wilson (High-Risk Borrower)
```csv
First_Name__c,Last_Name__c,Middle_Name__c,Date_of_Birth__c,Email__c,Phone__c,Address__c,City__c,State__c,Zip_Code__c,Employment_Status__c,Employer__c,Job_Title__c,Annual_Income__c,Monthly_Income__c,Employment_Length__c,Credit_Score__c,Credit_Score_Date__c,Marital_Status__c,Dependents__c,Bankruptcy__c,Foreclosure__c
David,Wilson,James,1980-09-30,david.wilson@email.com,555-0105,321 Elm St,Detroit,MI,48201,Self-Employed,Wilson Consulting,Consultant,90000,7500,8,580,2024-01-08,Divorced,1,TRUE,FALSE
```

## Sample Properties

### 1. Single Family Home - Anytown, CA
```csv
Property_Address__c,City__c,State__c,Zip_Code__c,Property_Type__c,Property_Use__c,Year_Built__c,Square_Footage__c,Bedrooms__c,Bathrooms__c,Lot_Size__c,Purchase_Price__c,Appraised_Value__c,Appraisal_Date__c,Appraiser__c,Property_Tax__c,HOA_Fee__c,Insurance__c,Flood_Zone__c,Property_Condition__c
123 Main St,Anytown,CA,90210,Single Family,Primary Residence,2015,2500,4,3,0.25,750000,760000,2024-01-20,John Appraiser,12000,0,2400,No,Excellent
```

### 2. Condo - Austin, TX
```csv
Property_Address__c,City__c,State__c,Zip_Code__c,Property_Type__c,Property_Use__c,Year_Built__c,Square_Footage__c,Bedrooms__c,Bathrooms__c,Lot_Size__c,Purchase_Price__c,Appraised_Value__c,Appraisal_Date__c,Appraiser__c,Property_Tax__c,HOA_Fee__c,Insurance__c,Flood_Zone__c,Property_Condition__c
789 Pine St,Austin,TX,78701,Condo,Primary Residence,2018,1200,2,2,0.05,450000,455000,2024-01-18,Jane Appraiser,8000,300,1800,No,Good
```

### 3. Townhouse - Springfield, IL
```csv
Property_Address__c,City__c,State__c,Zip_Code__c,Property_Type__c,Property_Use__c,Year_Built__c,Square_Footage__c,Bedrooms__c,Bathrooms__c,Lot_Size__c,Purchase_Price__c,Appraised_Value__c,Appraisal_Date__c,Appraiser__c,Property_Tax__c,HOA_Fee__c,Insurance__c,Flood_Zone__c,Property_Condition__c
456 Oak Ave,Springfield,IL,62701,Townhouse,Primary Residence,2010,1800,3,2.5,0.15,280000,285000,2024-01-22,Bob Appraiser,6000,150,1200,No,Good
```

### 4. Investment Property - Detroit, MI
```csv
Property_Address__c,City__c,State__c,Zip_Code__c,Property_Type__c,Property_Use__c,Year_Built__c,Square_Footage__c,Bedrooms__c,Bathrooms__c,Lot_Size__c,Purchase_Price__c,Appraised_Value__c,Appraisal_Date__c,Appraiser__c,Property_Tax__c,HOA_Fee__c,Insurance__c,Flood_Zone__c,Property_Condition__c
321 Elm St,Detroit,MI,48201,Single Family,Investment,2005,2000,3,2,0.3,180000,175000,2024-01-25,Mike Appraiser,4000,0,900,No,Fair
```

## Sample Credit Reports

### 1. John Smith Credit Report
```csv
Borrower__c,Credit_Bureau__c,Report_Date__c,Credit_Score__c,Credit_Score_Model__c,Payment_History__c,Credit_Utilization__c,Length_of_Credit__c,New_Credit__c,Credit_Mix__c,Public_Records__c,Collections__c,Inquiries__c,Derogatory_Marks__c,Bankruptcy__c,Foreclosure__c,Repossession__c,Charge_Off__c,Settlement__c
John Smith,All Three,2024-01-15,750,FICO,98,25,120,2,Mixed,0,0,3,0,FALSE,FALSE,FALSE,FALSE,FALSE
```

### 2. Sarah Smith Credit Report
```csv
Borrower__c,Credit_Bureau__c,Report_Date__c,Credit_Score__c,Credit_Score_Model__c,Payment_History__c,Credit_Utilization__c,Length_of_Credit__c,New_Credit__c,Credit_Mix__c,Public_Records__c,Collections__c,Inquiries__c,Derogatory_Marks__c,Bankruptcy__c,Foreclosure__c,Repossession__c,Charge_Off__c,Settlement__c
Sarah Smith,All Three,2024-01-15,720,FICO,95,30,96,1,Mixed,0,0,2,0,FALSE,FALSE,FALSE,FALSE,FALSE
```

### 3. Robert Johnson Credit Report
```csv
Borrower__c,Credit_Bureau__c,Report_Date__c,Credit_Score__c,Credit_Score_Model__c,Payment_History__c,Credit_Utilization__c,Length_of_Credit__c,New_Credit__c,Credit_Mix__c,Public_Records__c,Collections__c,Inquiries__c,Derogatory_Marks__c,Bankruptcy__c,Foreclosure__c,Repossession__c,Charge_Off__c,Settlement__c
Robert Johnson,All Three,2024-01-10,680,FICO,92,35,84,3,Mixed,0,0,4,1,FALSE,FALSE,FALSE,FALSE,FALSE
```

### 4. Maria Garcia Credit Report
```csv
Borrower__c,Credit_Bureau__c,Report_Date__c,Credit_Score__c,Credit_Score_Model__c,Payment_History__c,Credit_Utilization__c,Length_of_Credit__c,New_Credit__c,Credit_Mix__c,Public_Records__c,Collections__c,Inquiries__c,Derogatory_Marks__c,Bankruptcy__c,Foreclosure__c,Repossession__c,Charge_Off__c,Settlement__c
Maria Garcia,All Three,2024-01-12,650,FICO,90,40,60,2,Limited,0,0,3,0,FALSE,FALSE,FALSE,FALSE,FALSE
```

### 5. David Wilson Credit Report
```csv
Borrower__c,Credit_Bureau__c,Report_Date__c,Credit_Score__c,Credit_Score_Model__c,Payment_History__c,Credit_Utilization__c,Length_of_Credit__c,New_Credit__c,Credit_Mix__c,Public_Records__c,Collections__c,Inquiries__c,Derogatory_Marks__c,Bankruptcy__c,Foreclosure__c,Repossession__c,Charge_Off__c,Settlement__c
David Wilson,All Three,2024-01-08,580,FICO,85,60,120,4,Mixed,1,1,6,3,TRUE,FALSE,FALSE,FALSE,FALSE
```

## Sample Loan Applications

### 1. John & Sarah Smith - Conventional Loan
```csv
Application_Number__c,Borrower__c,Co_Borrower__c,Property__c,Loan_Product__c,Application_Status__c,Loan_Amount__c,Down_Payment__c,Loan_Term__c,Interest_Rate__c,Monthly_Payment__c,Application_Date__c,Target_Close_Date__c,Loan_Officer__c,Underwriter__c,Branch__c,Credit_Score__c,Debt_to_Income_Ratio__c,Loan_to_Value_Ratio__c,Risk_Score__c
LA-00001,John Smith,Sarah Smith,123 Main St,Conventional 30-Year Fixed,Approved,750000,50000,360,6.5,4740,2024-01-15,2024-02-15,Loan Officer 1,Underwriter 1,Branch 1,750,35,98.7,25
```

### 2. Robert Johnson - FHA Loan
```csv
Application_Number__c,Borrower__c,Co_Borrower__c,Property__c,Loan_Product__c,Application_Status__c,Loan_Amount__c,Down_Payment__c,Loan_Term__c,Interest_Rate__c,Monthly_Payment__c,Application_Date__c,Target_Close_Date__c,Loan_Officer__c,Underwriter__c,Branch__c,Credit_Score__c,Debt_to_Income_Ratio__c,Loan_to_Value_Ratio__c,Risk_Score__c
LA-00002,Robert Johnson,,456 Oak Ave,FHA 30-Year Fixed,In Progress,280000,14000,360,6.25,1725,2024-01-20,2024-02-20,Loan Officer 2,Underwriter 2,Branch 2,680,38,98.2,45
```

### 3. Maria Garcia - FHA Loan (First-Time Buyer)
```csv
Application_Number__c,Borrower__c,Co_Borrower__c,Property__c,Loan_Product__c,Application_Status__c,Loan_Amount__c,Down_Payment__c,Loan_Term__c,Interest_Rate__c,Monthly_Payment__c,Application_Date__c,Target_Close_Date__c,Loan_Officer__c,Underwriter__c,Branch__c,Credit_Score__c,Debt_to_Income_Ratio__c,Loan_to_Value_Ratio__c,Risk_Score__c
LA-00003,Maria Garcia,,789 Pine St,FHA 30-Year Fixed,Under Review,450000,22500,360,6.25,2770,2024-01-25,2024-02-25,Loan Officer 3,Underwriter 1,Branch 3,650,42,98.9,55
```

### 4. David Wilson - Conventional Loan (High-Risk)
```csv
Application_Number__c,Borrower__c,Co_Borrower__c,Property__c,Loan_Product__c,Application_Status__c,Loan_Amount__c,Down_Payment__c,Loan_Term__c,Interest_Rate__c,Monthly_Payment__c,Application_Date__c,Target_Close_Date__c,Loan_Officer__c,Underwriter__c,Branch__c,Credit_Score__c,Debt_to_Income_Ratio__c,Loan_to_Value_Ratio__c,Risk_Score__c
LA-00004,David Wilson,,321 Elm St,Conventional 30-Year Fixed,Declined,180000,18000,360,6.5,1138,2024-01-30,2024-03-01,Loan Officer 4,Underwriter 3,Branch 4,580,55,102.9,85
```

## Sample Documents

### 1. Income Documents
```csv
Document_Name__c,Document_Type__c,Required__c,Collected__c,Collection_Date__c,Status__c,Notes__c
Pay Stub - January 2024,Income,TRUE,TRUE,2024-01-15,Collected,Most recent pay stub
W-2 Form - 2023,Income,TRUE,TRUE,2024-01-16,Collected,2023 W-2 form
Bank Statements - 3 Months,Asset,TRUE,TRUE,2024-01-17,Collected,Checking and savings accounts
```

### 2. Property Documents
```csv
Document_Name__c,Document_Type__c,Required__c,Collected__c,Collection_Date__c,Status__c,Notes__c
Property Appraisal,Property,TRUE,TRUE,2024-01-20,Collected,Professional appraisal report
Title Insurance,Property,TRUE,TRUE,2024-01-22,Collected,Title insurance policy
Homeowners Insurance,Insurance,TRUE,TRUE,2024-01-25,Collected,Insurance policy declaration
```

### 3. Credit Documents
```csv
Document_Name__c,Document_Type__c,Required__c,Collected__c,Collection_Date__c,Status__c,Notes__c
Credit Report,Credit,TRUE,TRUE,2024-01-15,Collected,Three-bureau credit report
Credit Explanation Letter,Credit,FALSE,TRUE,2024-01-18,Collected,Explanation for credit issues
```

## Sample Leads

### 1. Website Lead
```csv
FirstName,LastName,Email,Phone,Company,LeadSource,Status,Amount,Description
Michael,Brown,michael.brown@email.com,555-0201,Self-Employed,Website,Open - Not Contacted,500000,Interested in refinancing current home
```

### 2. Phone Lead
```csv
FirstName,LastName,Email,Phone,Company,LeadSource,Status,Amount,Description
Jennifer,Davis,jennifer.davis@email.com,555-0202,Healthcare Corp,Phone,Working - Contacted,350000,First-time home buyer looking for FHA loan
```

### 3. Referral Lead
```csv
FirstName,LastName,Email,Phone,Company,LeadSource,Status,Amount,Description
Christopher,Lee,chris.lee@email.com,555-0203,Tech Startup,Referral,Working - Contacted,800000,Looking for jumbo loan for new home
```

## Sample Tasks

### 1. New Application Tasks
```csv
Subject,Status,Priority,ActivityDate,Description,Owner
New Loan Application - John Smith,Not Started,High,2024-01-16,Review new loan application and begin processing,Loan Officer 1
Credit Report Analysis - John Smith,Not Started,Medium,2024-01-17,Analyze credit report and assess risk,Underwriter 1
Document Collection - John Smith,Not Started,Medium,2024-01-18,Follow up with borrower to collect required documents,Loan Officer 1
```

### 2. Underwriting Tasks
```csv
Subject,Status,Priority,ActivityDate,Description,Owner
Underwriting Review - Robert Johnson,In Progress,High,2024-01-22,Complete underwriting review and make recommendation,Underwriter 2
High-Risk Application Review - David Wilson,Not Started,High,2024-01-31,Review high-risk application and make decision,Branch Manager 1
```

## Sample Users

### 1. Loan Officers
```csv
FirstName,LastName,Email,Title,Department,Phone
John,Anderson,john.anderson@company.com,Senior Loan Officer,Sales,555-1001
Sarah,Williams,sarah.williams@company.com,Loan Officer,Sales,555-1002
Michael,Johnson,michael.johnson@company.com,Loan Officer,Sales,555-1003
Lisa,Brown,lisa.brown@company.com,Loan Officer,Sales,555-1004
```

### 2. Underwriters
```csv
FirstName,LastName,Email,Title,Department,Phone
David,Smith,david.smith@company.com,Senior Underwriter,Underwriting,555-2001
Jennifer,Garcia,jennifer.garcia@company.com,Underwriter,Underwriting,555-2002
Robert,Miller,robert.miller@company.com,Underwriter,Underwriting,555-2003
```

### 3. Branch Managers
```csv
FirstName,LastName,Email,Title,Department,Phone
Patricia,Davis,patricia.davis@company.com,Branch Manager,Management,555-3001
James,Wilson,james.wilson@company.com,Branch Manager,Management,555-3002
```

## Demo Scenarios

### Scenario 1: Standard Conventional Loan
- **Borrower**: John & Sarah Smith
- **Property**: Single family home in Anytown, CA
- **Loan Amount**: $750,000
- **Status**: Approved
- **Key Points**: High credit scores, low DTI, excellent property condition

### Scenario 2: First-Time Buyer FHA Loan
- **Borrower**: Maria Garcia
- **Property**: Condo in Austin, TX
- **Loan Amount**: $450,000
- **Status**: Under Review
- **Key Points**: First-time buyer, FHA loan, good credit score

### Scenario 3: High-Risk Application
- **Borrower**: David Wilson
- **Property**: Investment property in Detroit, MI
- **Loan Amount**: $180,000
- **Status**: Declined
- **Key Points**: Previous bankruptcy, high DTI, investment property

### Scenario 4: New Application Flow
- **Borrower**: Michael Brown (from lead)
- **Property**: TBD
- **Loan Amount**: $500,000
- **Status**: New
- **Key Points**: Lead conversion, initial qualification

## Data Import Instructions

### 1. Import Order
1. Loan Products
2. Borrowers
3. Properties
4. Credit Reports
5. Loan Applications
6. Documents
7. Leads
8. Tasks
9. Users

### 2. Import Settings
- Use Data Import Wizard
- Enable "Allow partial success"
- Map all required fields
- Validate data before import

### 3. Post-Import Steps
1. Verify all records created
2. Check relationships
3. Update any missing fields
4. Test workflows and automations
5. Verify reports and dashboards

## Demo Data Maintenance

### 1. Regular Updates
- Update credit scores monthly
- Refresh property values quarterly
- Update interest rates weekly
- Maintain realistic timelines

### 2. Data Cleanup
- Archive old applications
- Remove test data
- Update contact information
- Maintain data quality

### 3. Performance Monitoring
- Monitor data volume
- Check system performance
- Optimize queries
- Maintain indexes