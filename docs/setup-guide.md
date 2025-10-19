# Salesforce Sales Cloud LOS Demo - Setup Guide

## Phase 1: Initial Org Setup

### 1.1 Enable Required Features
1. **Setup → Company Settings → Company Information**
   - Enable "Enable Enhanced Email" if not already enabled
   - Set timezone to your local timezone

2. **Setup → Security → Session Settings**
   - Set session timeout to 8 hours for demo purposes

3. **Setup → Data → Data Integration Rules**
   - Enable "Allow duplicate management rules"

### 1.2 User Setup
1. Create demo users with appropriate roles:
   - **Loan Officer** (Standard User + Custom Permission Set)
   - **Underwriter** (Standard User + Custom Permission Set)
   - **Branch Manager** (Standard User + Custom Permission Set)
   - **System Administrator** (System Administrator)

2. **Setup → Users → Permission Sets**
   - Create "LOS Loan Officer" permission set
   - Create "LOS Underwriter" permission set
   - Create "LOS Branch Manager" permission set

## Phase 2: Custom Objects Creation

### 2.1 Core Objects
Create the following custom objects in this order:

#### Loan Application (Loan_Application__c)
- **API Name**: Loan_Application__c
- **Plural Label**: Loan Applications
- **Record Name**: Auto Number (LA-{00000})
- **Allow Search**: Yes
- **Allow Reports**: Yes
- **Track Field History**: Yes

#### Borrower (Borrower__c)
- **API Name**: Borrower__c
- **Plural Label**: Borrowers
- **Record Name**: Text (First Name + Last Name)
- **Allow Search**: Yes
- **Allow Reports**: Yes
- **Track Field History**: Yes

#### Property (Property__c)
- **API Name**: Property__c
- **Plural Label**: Properties
- **Record Name**: Text (Property Address)
- **Allow Search**: Yes
- **Allow Reports**: Yes
- **Track Field History**: Yes

#### Loan Product (Loan_Product__c)
- **API Name**: Loan_Product__c
- **Plural Label**: Loan Products
- **Record Name**: Text (Product Name)
- **Allow Search**: Yes
- **Allow Reports**: Yes
- **Track Field History**: Yes

#### Credit Report (Credit_Report__c)
- **API Name**: Credit_Report__c
- **Plural Label**: Credit Reports
- **Record Name**: Auto Number (CR-{00000})
- **Allow Search**: Yes
- **Allow Reports**: Yes
- **Track Field History**: Yes

#### Document (Document__c)
- **API Name**: Document__c
- **Plural Label**: Documents
- **Record Name**: Text (Document Name)
- **Allow Search**: Yes
- **Allow Reports**: Yes
- **Track Field History**: Yes

### 2.2 Custom Fields Setup
Detailed field configurations are provided in the [Data Model Documentation](data-model.md).

## Phase 3: Page Layouts and Record Types

### 3.1 Page Layouts
1. **Loan Application Layouts**:
   - Loan Officer Layout
   - Underwriter Layout
   - Branch Manager Layout

2. **Borrower Layouts**:
   - Standard Layout
   - Read-Only Layout

3. **Property Layouts**:
   - Standard Layout
   - Appraisal Layout

### 3.2 Record Types
1. **Loan Application Record Types**:
   - New Application
   - In Progress
   - Under Review
   - Approved
   - Declined
   - Funded

## Phase 4: Automation Setup

### 4.1 Process Builder Flows
1. **Lead to Application Conversion**
2. **Application Status Updates**
3. **Document Collection Notifications**
4. **Approval Workflow Triggers**

### 4.2 Validation Rules
1. **Loan Amount Validation**
2. **Required Field Validation**
3. **Status Transition Rules**

### 4.3 Workflow Rules
1. **Email Notifications**
2. **Field Updates**
3. **Task Creation**

## Phase 5: Reports and Dashboards

### 5.1 Key Reports
1. **Loan Pipeline Report**
2. **Application Status Report**
3. **Performance Metrics Report**
4. **Risk Assessment Report**

### 5.2 Dashboards
1. **Executive Dashboard**
2. **Loan Officer Dashboard**
3. **Underwriter Dashboard**
4. **Branch Manager Dashboard**

## Phase 6: Sample Data

### 6.1 Data Import
1. Import sample loan products
2. Import sample borrowers
3. Import sample properties
4. Create sample loan applications
5. Generate sample credit reports

### 6.2 Test Scenarios
1. **New Application Flow**
2. **Underwriting Process**
3. **Approval Workflow**
4. **Document Collection**
5. **Funding Process**

## Phase 7: Integration Setup

### 7.1 External System Connections
1. **Credit Bureau Integration** (Mock)
2. **Document Management System**
3. **E-signature Platform**
4. **Banking System Connection**

### 7.2 API Endpoints
1. Create REST API endpoints for external integrations
2. Set up webhook handlers
3. Configure authentication

## Phase 8: Testing and Validation

### 8.1 User Acceptance Testing
1. Test all user roles and permissions
2. Validate all workflows and automations
3. Test integration points
4. Verify report accuracy

### 8.2 Performance Testing
1. Test with large data volumes
2. Validate response times
3. Check system limits

## Phase 9: Demo Preparation

### 9.1 Demo Environment
1. Clean up test data
2. Prepare sample scenarios
3. Set up demo user accounts
4. Prepare presentation materials

### 9.2 Backup and Documentation
1. Create org backup
2. Document all customizations
3. Prepare rollback procedures
4. Create user training materials

## Troubleshooting

### Common Issues
1. **Permission Errors**: Check permission sets and field-level security
2. **Workflow Failures**: Verify criteria and actions
3. **Integration Issues**: Check API credentials and endpoints
4. **Report Errors**: Validate field references and filters

### Support Resources
- Salesforce Trailhead modules
- Salesforce Developer Documentation
- Community forums and support cases