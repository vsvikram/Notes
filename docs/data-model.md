# LOS Data Model - Salesforce Sales Cloud

## Overview
This document outlines the custom data model for the Loan Origination System (LOS) built on Salesforce Sales Cloud. The model is designed to handle complex loan origination workflows while maintaining data integrity and compliance requirements.

## Object Relationships

```
Lead → Loan Application → Borrower
                    → Property
                    → Credit Report
                    → Document
                    → Loan Product
```

## Custom Objects

### 1. Loan Application (Loan_Application__c)

**Purpose**: Central object that tracks loan applications from initial submission to funding.

#### Key Fields

| Field Name | API Name | Type | Description |
|------------|----------|------|-------------|
| Application Number | Application_Number__c | Auto Number | LA-{00000} |
| Borrower | Borrower__c | Lookup | Primary borrower |
| Co-Borrower | Co_Borrower__c | Lookup | Secondary borrower |
| Property | Property__c | Lookup | Property being financed |
| Loan Product | Loan_Product__c | Lookup | Selected loan product |
| Application Status | Application_Status__c | Picklist | New, In Progress, Under Review, Approved, Declined, Funded |
| Loan Amount | Loan_Amount__c | Currency | Requested loan amount |
| Down Payment | Down_Payment__c | Currency | Down payment amount |
| Loan Term | Loan_Term__c | Number | Loan term in months |
| Interest Rate | Interest_Rate__c | Percent | Interest rate |
| Monthly Payment | Monthly_Payment__c | Currency | Calculated monthly payment |
| Application Date | Application_Date__c | Date | Date application was submitted |
| Target Close Date | Target_Close_Date__c | Date | Expected closing date |
| Actual Close Date | Actual_Close_Date__c | Date | Actual closing date |
| Loan Officer | Loan_Officer__c | Lookup | Assigned loan officer |
| Underwriter | Underwriter__c | Lookup | Assigned underwriter |
| Branch | Branch__c | Lookup | Originating branch |
| Credit Score | Credit_Score__c | Number | Primary borrower's credit score |
| Debt-to-Income Ratio | Debt_to_Income_Ratio__c | Percent | Calculated DTI ratio |
| Loan-to-Value Ratio | Loan_to_Value_Ratio__c | Percent | Calculated LTV ratio |
| Risk Score | Risk_Score__c | Number | Calculated risk score |
| Notes | Notes__c | Long Text | Additional notes |
| Internal Comments | Internal_Comments__c | Long Text | Internal comments |

#### Picklist Values

**Application Status**:
- New
- In Progress
- Under Review
- Approved
- Declined
- Funded
- Cancelled

### 2. Borrower (Borrower__c)

**Purpose**: Stores detailed information about borrowers and co-borrowers.

#### Key Fields

| Field Name | API Name | Type | Description |
|------------|----------|------|-------------|
| First Name | First_Name__c | Text | Borrower's first name |
| Last Name | Last_Name__c | Text | Borrower's last name |
| Middle Name | Middle_Name__c | Text | Borrower's middle name |
| Date of Birth | Date_of_Birth__c | Date | Borrower's date of birth |
| SSN | SSN__c | Text | Social Security Number (encrypted) |
| Email | Email__c | Email | Primary email address |
| Phone | Phone__c | Phone | Primary phone number |
| Address | Address__c | Text | Current address |
| City | City__c | Text | Current city |
| State | State__c | Text | Current state |
| Zip Code | Zip_Code__c | Text | Current zip code |
| Employment Status | Employment_Status__c | Picklist | Employed, Self-Employed, Unemployed, Retired |
| Employer | Employer__c | Text | Current employer |
| Job Title | Job_Title__c | Text | Current job title |
| Annual Income | Annual_Income__c | Currency | Annual income |
| Monthly Income | Monthly_Income__c | Currency | Monthly income |
| Employment Length | Employment_Length__c | Number | Years at current job |
| Credit Score | Credit_Score__c | Number | Current credit score |
| Credit Score Date | Credit_Score_Date__c | Date | Date credit score was obtained |
| Marital Status | Marital_Status__c | Picklist | Single, Married, Divorced, Widowed |
| Dependents | Dependents__c | Number | Number of dependents |
| Bankruptcy | Bankruptcy__c | Checkbox | Has declared bankruptcy |
| Bankruptcy Date | Bankruptcy_Date__c | Date | Date of bankruptcy |
| Foreclosure | Foreclosure__c | Checkbox | Has had foreclosure |
| Foreclosure Date | Foreclosure_Date__c | Date | Date of foreclosure |

#### Picklist Values

**Employment Status**:
- Employed
- Self-Employed
- Unemployed
- Retired
- Student

**Marital Status**:
- Single
- Married
- Divorced
- Widowed
- Separated

### 3. Property (Property__c)

**Purpose**: Stores information about the property being financed.

#### Key Fields

| Field Name | API Name | Type | Description |
|------------|----------|------|-------------|
| Property Address | Property_Address__c | Text | Full property address |
| City | City__c | Text | Property city |
| State | State__c | Text | Property state |
| Zip Code | Zip_Code__c | Text | Property zip code |
| Property Type | Property_Type__c | Picklist | Single Family, Condo, Townhouse, Multi-Family |
| Property Use | Property_Use__c | Picklist | Primary Residence, Secondary Residence, Investment |
| Year Built | Year_Built__c | Number | Year property was built |
| Square Footage | Square_Footage__c | Number | Property square footage |
| Bedrooms | Bedrooms__c | Number | Number of bedrooms |
| Bathrooms | Bathrooms__c | Number | Number of bathrooms |
| Lot Size | Lot_Size__c | Number | Lot size in acres |
| Purchase Price | Purchase_Price__c | Currency | Purchase price |
| Appraised Value | Appraised_Value__c | Currency | Appraised value |
| Appraisal Date | Appraisal_Date__c | Date | Date of appraisal |
| Appraiser | Appraiser__c | Text | Appraiser name |
| Property Tax | Property_Tax__c | Currency | Annual property tax |
| HOA Fee | HOA_Fee__c | Currency | Monthly HOA fee |
| Insurance | Insurance__c | Currency | Annual insurance cost |
| Flood Zone | Flood_Zone__c | Picklist | Yes, No, Unknown |
| Property Condition | Property_Condition__c | Picklist | Excellent, Good, Fair, Poor |
| Special Features | Special_Features__c | Long Text | Special property features |

#### Picklist Values

**Property Type**:
- Single Family
- Condo
- Townhouse
- Multi-Family
- Manufactured
- Commercial

**Property Use**:
- Primary Residence
- Secondary Residence
- Investment
- Commercial

**Flood Zone**:
- Yes
- No
- Unknown

**Property Condition**:
- Excellent
- Good
- Fair
- Poor

### 4. Loan Product (Loan_Product__c)

**Purpose**: Defines available loan products and their terms.

#### Key Fields

| Field Name | API Name | Type | Description |
|------------|----------|------|-------------|
| Product Name | Product_Name__c | Text | Name of the loan product |
| Product Code | Product_Code__c | Text | Unique product code |
| Product Type | Product_Type__c | Picklist | Conventional, FHA, VA, USDA, Jumbo |
| Interest Rate Type | Interest_Rate_Type__c | Picklist | Fixed, ARM, Interest Only |
| Min Loan Amount | Min_Loan_Amount__c | Currency | Minimum loan amount |
| Max Loan Amount | Max_Loan_Amount__c | Currency | Maximum loan amount |
| Min Credit Score | Min_Credit_Score__c | Number | Minimum credit score required |
| Max LTV | Max_LTV__c | Percent | Maximum loan-to-value ratio |
| Max DTI | Max_DTI__c | Percent | Maximum debt-to-income ratio |
| Min Term | Min_Term__c | Number | Minimum loan term in months |
| Max Term | Max_Term__c | Number | Maximum loan term in months |
| Interest Rate | Interest_Rate__c | Percent | Current interest rate |
| Points | Points__c | Number | Points required |
| Origination Fee | Origination_Fee__c | Currency | Origination fee |
| Processing Fee | Processing_Fee__c | Currency | Processing fee |
| Underwriting Fee | Underwriting_Fee__c | Currency | Underwriting fee |
| Appraisal Fee | Appraisal_Fee__c | Currency | Appraisal fee |
| Title Fee | Title_Fee__c | Currency | Title fee |
| Recording Fee | Recording_Fee__c | Currency | Recording fee |
| Prepayment Penalty | Prepayment_Penalty__c | Checkbox | Has prepayment penalty |
| Balloon Payment | Balloon_Payment__c | Checkbox | Has balloon payment |
| Active | Active__c | Checkbox | Product is active |
| Description | Description__c | Long Text | Product description |

#### Picklist Values

**Product Type**:
- Conventional
- FHA
- VA
- USDA
- Jumbo
- Construction
- Refinance

**Interest Rate Type**:
- Fixed
- ARM
- Interest Only
- Balloon

### 5. Credit Report (Credit_Report__c)

**Purpose**: Stores credit report information and analysis.

#### Key Fields

| Field Name | API Name | Type | Description |
|------------|----------|------|-------------|
| Report Number | Report_Number__c | Auto Number | CR-{00000} |
| Borrower | Borrower__c | Lookup | Associated borrower |
| Credit Bureau | Credit_Bureau__c | Picklist | Experian, Equifax, TransUnion, All Three |
| Report Date | Report_Date__c | Date | Date report was pulled |
| Credit Score | Credit_Score__c | Number | Credit score |
| Credit Score Model | Credit_Score_Model__c | Picklist | FICO, VantageScore |
| Payment History | Payment_History__c | Percent | Payment history percentage |
| Credit Utilization | Credit_Utilization__c | Percent | Credit utilization ratio |
| Length of Credit | Length_of_Credit__c | Number | Length of credit history in months |
| New Credit | New_Credit__c | Number | Number of new credit accounts |
| Credit Mix | Credit_Mix__c | Text | Types of credit accounts |
| Public Records | Public_Records__c | Number | Number of public records |
| Collections | Collections__c | Number | Number of collections |
| Inquiries | Inquiries__c | Number | Number of recent inquiries |
| Derogatory Marks | Derogatory_Marks__c | Number | Number of derogatory marks |
| Bankruptcy | Bankruptcy__c | Checkbox | Has bankruptcy |
| Foreclosure | Foreclosure__c | Checkbox | Has foreclosure |
| Repossession | Repossession__c | Checkbox | Has repossession |
| Charge Off | Charge_Off__c | Checkbox | Has charge off |
| Settlement | Settlement__c | Checkbox | Has settlement |
| Risk Factors | Risk_Factors__c | Long Text | Identified risk factors |
| Recommendations | Recommendations__c | Long Text | Credit recommendations |

#### Picklist Values

**Credit Bureau**:
- Experian
- Equifax
- TransUnion
- All Three

**Credit Score Model**:
- FICO
- VantageScore
- Other

### 6. Document (Document__c)

**Purpose**: Tracks required and collected documents.

#### Key Fields

| Field Name | API Name | Type | Description |
|------------|----------|------|-------------|
| Document Name | Document_Name__c | Text | Name of the document |
| Document Type | Document_Type__c | Picklist | Income, Asset, Property, Credit, Other |
| Required | Required__c | Checkbox | Document is required |
| Collected | Collected__c | Checkbox | Document has been collected |
| Collection Date | Collection_Date__c | Date | Date document was collected |
| Expiration Date | Expiration_Date__c | Date | Document expiration date |
| File | File__c | File | Uploaded document file |
| File Size | File_Size__c | Number | File size in bytes |
| File Type | File_Type__c | Text | File type/extension |
| Status | Status__c | Picklist | Pending, Collected, Expired, Rejected |
| Rejection Reason | Rejection_Reason__c | Text | Reason for rejection |
| Notes | Notes__c | Long Text | Additional notes |

#### Picklist Values

**Document Type**:
- Income
- Asset
- Property
- Credit
- Identity
- Insurance
- Other

**Status**:
- Pending
- Collected
- Expired
- Rejected

## Validation Rules

### Loan Application Validation Rules

1. **Loan Amount Validation**
   - Loan amount must be greater than $0
   - Loan amount must not exceed maximum for selected product

2. **Required Field Validation**
   - Borrower is required
   - Property is required
   - Loan Product is required
   - Application Date is required

3. **Status Transition Validation**
   - Cannot move from "Funded" to any other status
   - Cannot move from "Declined" to "Approved" without manager approval

### Borrower Validation Rules

1. **Age Validation**
   - Borrower must be at least 18 years old
   - Borrower must be under 100 years old

2. **Income Validation**
   - Annual income must be greater than $0
   - Monthly income must be greater than $0

### Property Validation Rules

1. **Address Validation**
   - Property address is required
   - City, state, and zip code are required

2. **Value Validation**
   - Purchase price must be greater than $0
   - Appraised value must be greater than $0

## Workflow Rules

### Email Notifications

1. **Application Submitted**
   - Notify loan officer when application is submitted
   - Notify underwriter when application is ready for review

2. **Status Changes**
   - Notify borrower when status changes
   - Notify loan officer when status changes

3. **Document Collection**
   - Notify borrower when documents are required
   - Notify loan officer when documents are collected

### Field Updates

1. **Calculated Fields**
   - Update monthly payment when loan amount or interest rate changes
   - Update DTI ratio when income or debt changes
   - Update LTV ratio when loan amount or property value changes

2. **Status Updates**
   - Update application status based on document collection
   - Update application status based on credit score

## Security and Sharing

### Object-Level Security
- All custom objects are accessible to users with appropriate permission sets
- System administrators have full access
- Custom permission sets control access by role

### Field-Level Security
- Sensitive fields (SSN, income) are restricted to authorized users
- Credit score fields are restricted to underwriters and managers
- Internal comments are restricted to internal users

### Sharing Rules
- Loan officers can see applications assigned to them
- Underwriters can see applications assigned to them
- Branch managers can see all applications in their branch
- System administrators can see all applications

## Data Migration

### Import Templates
- CSV templates provided for all custom objects
- Data validation rules applied during import
- Error handling for invalid data

### Data Mapping
- Field mapping from legacy systems
- Data transformation rules
- Duplicate detection and handling

## Performance Considerations

### Indexing
- Custom indexes on frequently queried fields
- Compound indexes for complex queries
- Regular index maintenance

### Data Volume
- Archiving strategy for old applications
- Data retention policies
- Storage optimization

## Compliance and Audit

### Field History Tracking
- All custom objects have field history tracking enabled
- Critical fields are tracked for audit purposes
- History retention policies

### Data Retention
- Data retention policies for different object types
- Automated data archiving
- Compliance reporting

### Audit Trail
- Complete audit trail for all changes
- User activity tracking
- System change logging