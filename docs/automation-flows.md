# LOS Automation Flows - Salesforce Sales Cloud

## Overview
This document outlines the Process Builder flows and automation rules for the Loan Origination System. These automations streamline the loan origination process, reduce manual work, and ensure consistent data quality.

## Process Builder Flows

### 1. Lead to Application Conversion Flow

**Trigger**: When a Lead is converted to a Loan Application
**Purpose**: Automatically populate loan application fields from lead data

#### Process Steps

1. **Start Process**
   - Object: Lead
   - Criteria: Lead is converted AND Lead Source = "Website" OR "Phone" OR "Referral"

2. **Create Loan Application Record**
   - Action: Create Record
   - Object: Loan Application
   - Field Mappings:
     - Borrower: Lookup to converted Contact
     - Loan Amount: Lead.Amount
     - Application Date: TODAY()
     - Application Status: "New"
     - Loan Officer: Lead.Owner
     - Branch: Lead.Owner.Branch

3. **Update Lead Status**
   - Action: Update Records
   - Object: Lead
   - Field Updates:
     - Status: "Converted - Application Created"

4. **Create Task for Loan Officer**
   - Action: Create Task
   - Subject: "New Loan Application - {Lead.Name}"
   - Priority: High
   - Due Date: TODAY() + 1
   - Assigned To: Lead.Owner

### 2. Application Status Change Flow

**Trigger**: When Loan Application Status changes
**Purpose**: Automatically update related records and send notifications

#### Process Steps

1. **Start Process**
   - Object: Loan Application
   - Criteria: Application Status changes

2. **Update Borrower Status**
   - Action: Update Records
   - Object: Borrower
   - Criteria: Borrower = Loan Application.Borrower
   - Field Updates:
     - Status: Loan Application.Application Status

3. **Send Email Notification**
   - Action: Send Email
   - Template: "Application Status Update"
   - Recipients: Borrower.Email
   - Subject: "Your Loan Application Status Update"

4. **Create Activity Record**
   - Action: Create Task
   - Subject: "Status Changed to {Application Status}"
   - Assigned To: Loan Officer
   - Due Date: TODAY()

### 3. Document Collection Flow

**Trigger**: When a Document is marked as "Collected"
**Purpose**: Check if all required documents are collected and update application status

#### Process Steps

1. **Start Process**
   - Object: Document
   - Criteria: Status = "Collected" AND Required = true

2. **Check All Required Documents**
   - Action: Get Records
   - Object: Document
   - Criteria: Related to same Loan Application AND Required = true AND Status != "Collected"

3. **Update Application Status**
   - Action: Update Records
   - Object: Loan Application
   - Criteria: All required documents collected
   - Field Updates:
     - Application Status: "In Progress"

4. **Create Underwriting Task**
   - Action: Create Task
   - Subject: "Application Ready for Underwriting"
   - Assigned To: Underwriter
   - Due Date: TODAY() + 2

### 4. Credit Report Integration Flow

**Trigger**: When a Credit Report is created
**Purpose**: Automatically update loan application with credit information

#### Process Steps

1. **Start Process**
   - Object: Credit Report
   - Criteria: Credit Report is created

2. **Update Loan Application**
   - Action: Update Records
   - Object: Loan Application
   - Field Updates:
     - Credit Score: Credit Report.Credit Score
     - Risk Score: Calculate based on credit score and other factors

3. **Create Risk Assessment Task**
   - Action: Create Task
   - Subject: "Credit Report Analysis Required"
   - Assigned To: Underwriter
   - Due Date: TODAY() + 1

### 5. Approval Workflow Flow

**Trigger**: When Loan Application Status = "Under Review"
**Purpose**: Route application to appropriate approver based on loan amount

#### Process Steps

1. **Start Process**
   - Object: Loan Application
   - Criteria: Application Status = "Under Review"

2. **Route to Branch Manager**
   - Action: Create Task
   - Criteria: Loan Amount < $500,000
   - Subject: "Loan Application Approval Required"
   - Assigned To: Branch Manager
   - Due Date: TODAY() + 3

3. **Route to Regional Manager**
   - Action: Create Task
   - Criteria: Loan Amount >= $500,000
   - Subject: "High-Value Loan Application Approval Required"
   - Assigned To: Regional Manager
   - Due Date: TODAY() + 5

### 6. Funding Notification Flow

**Trigger**: When Loan Application Status = "Funded"
**Purpose**: Send notifications and create post-funding tasks

#### Process Steps

1. **Start Process**
   - Object: Loan Application
   - Criteria: Application Status = "Funded"

2. **Send Borrower Notification**
   - Action: Send Email
   - Template: "Loan Funded Notification"
   - Recipients: Borrower.Email
   - Subject: "Congratulations! Your Loan Has Been Funded"

3. **Create Post-Funding Tasks**
   - Action: Create Task
   - Subject: "Post-Funding Follow-up"
   - Assigned To: Loan Officer
   - Due Date: TODAY() + 7

4. **Update Property Status**
   - Action: Update Records
   - Object: Property
   - Field Updates:
     - Status: "Funded"

## Workflow Rules

### 1. Application Submitted Notification

**Object**: Loan Application
**Trigger**: Created
**Criteria**: Application Status = "New"

**Actions**:
- Send Email to Loan Officer
- Create Task for Underwriter
- Update Lead Status

### 2. Credit Score Update

**Object**: Credit Report
**Trigger**: Created or Updated
**Criteria**: Credit Score field is updated

**Actions**:
- Update Loan Application Credit Score
- Create Risk Assessment Task
- Send Notification to Underwriter

### 3. Document Expiration Alert

**Object**: Document
**Trigger**: Created or Updated
**Criteria**: Expiration Date is within 30 days

**Actions**:
- Create Task for Loan Officer
- Send Email to Borrower
- Update Document Status

### 4. High-Risk Application Alert

**Object**: Loan Application
**Trigger**: Created or Updated
**Criteria**: Risk Score > 80 OR Credit Score < 600

**Actions**:
- Send Email to Branch Manager
- Create High-Priority Task
- Update Application Status to "Under Review"

## Validation Rules

### 1. Loan Amount Validation

**Object**: Loan Application
**Error Condition**: Loan Amount < 0 OR Loan Amount > Loan Product.Max Loan Amount
**Error Message**: "Loan amount must be between $0 and the maximum allowed for the selected product."

### 2. Credit Score Validation

**Object**: Credit Report
**Error Condition**: Credit Score < 300 OR Credit Score > 850
**Error Message**: "Credit score must be between 300 and 850."

### 3. Required Field Validation

**Object**: Loan Application
**Error Condition**: Borrower is null OR Property is null OR Loan Product is null
**Error Message**: "Borrower, Property, and Loan Product are required fields."

### 4. Status Transition Validation

**Object**: Loan Application
**Error Condition**: Status changes from "Funded" to any other status
**Error Message**: "Cannot change status from 'Funded' to any other status."

## Field Updates

### 1. Monthly Payment Calculation

**Object**: Loan Application
**Trigger**: Loan Amount, Interest Rate, or Loan Term changes
**Formula**: PMT(Interest Rate/12, Loan Term, Loan Amount)

### 2. DTI Ratio Calculation

**Object**: Loan Application
**Trigger**: Borrower Annual Income or Monthly Debt changes
**Formula**: (Monthly Debt / (Annual Income/12)) * 100

### 3. LTV Ratio Calculation

**Object**: Loan Application
**Trigger**: Loan Amount or Property Appraised Value changes
**Formula**: (Loan Amount / Property Appraised Value) * 100

### 4. Risk Score Calculation

**Object**: Loan Application
**Trigger**: Credit Score, DTI Ratio, or LTV Ratio changes
**Formula**: Complex calculation based on multiple factors

## Email Templates

### 1. Application Submitted

**Subject**: "Your Loan Application Has Been Submitted"
**Body**: 
```
Dear {Borrower.First_Name},

Thank you for submitting your loan application. We have received your application and will begin processing it immediately.

Application Number: {Loan_Application.Application_Number}
Loan Amount: {Loan_Application.Loan_Amount}
Application Date: {Loan_Application.Application_Date}

We will keep you updated on the status of your application. If you have any questions, please contact your loan officer.

Best regards,
The Loan Team
```

### 2. Status Update

**Subject**: "Your Loan Application Status Update"
**Body**:
```
Dear {Borrower.First_Name},

Your loan application status has been updated to: {Loan_Application.Application_Status}

Application Number: {Loan_Application.Application_Number}

If you have any questions, please contact your loan officer.

Best regards,
The Loan Team
```

### 3. Document Required

**Subject**: "Additional Documents Required for Your Loan Application"
**Body**:
```
Dear {Borrower.First_Name},

We need additional documents to process your loan application:

Application Number: {Loan_Application.Application_Number}

Required Documents:
- [List of required documents]

Please submit these documents as soon as possible to avoid delays in processing.

Best regards,
The Loan Team
```

### 4. Loan Approved

**Subject**: "Congratulations! Your Loan Has Been Approved"
**Body**:
```
Dear {Borrower.First_Name},

Great news! Your loan application has been approved.

Application Number: {Loan_Application.Application_Number}
Loan Amount: {Loan_Application.Loan_Amount}
Interest Rate: {Loan_Application.Interest_Rate}
Monthly Payment: {Loan_Application.Monthly_Payment}

Next steps:
1. Review and sign your loan documents
2. Schedule your closing appointment
3. Bring required identification to closing

Your loan officer will contact you to schedule the closing.

Congratulations!
The Loan Team
```

## Task Templates

### 1. New Application Review

**Subject**: "New Loan Application - {Borrower.Name}"
**Description**: "Review new loan application and begin processing"
**Priority**: High
**Due Date**: 1 day

### 2. Credit Report Analysis

**Subject**: "Credit Report Analysis - {Borrower.Name}"
**Description**: "Analyze credit report and assess risk"
**Priority**: Medium
**Due Date**: 2 days

### 3. Document Collection

**Subject**: "Collect Required Documents - {Borrower.Name}"
**Description**: "Follow up with borrower to collect required documents"
**Priority**: Medium
**Due Date**: 3 days

### 4. Underwriting Review

**Subject**: "Underwriting Review - {Borrower.Name}"
**Description**: "Complete underwriting review and make recommendation"
**Priority**: High
**Due Date**: 5 days

### 5. Approval Decision

**Subject**: "Loan Approval Decision - {Borrower.Name}"
**Description**: "Review and approve/decline loan application"
**Priority**: High
**Due Date**: 3 days

## Error Handling

### 1. Process Builder Error Handling

- All processes include error handling
- Failed processes are logged for review
- Automatic retry for transient errors
- Manual intervention for persistent errors

### 2. Workflow Rule Error Handling

- Validation rules prevent invalid data entry
- Clear error messages guide users
- Automatic field updates handle calculations
- Email notifications for critical errors

### 3. Integration Error Handling

- API call failures are logged
- Retry mechanisms for transient failures
- Fallback processes for critical failures
- Monitoring and alerting for system issues

## Performance Optimization

### 1. Process Builder Optimization

- Use efficient criteria to minimize process triggers
- Batch operations where possible
- Avoid recursive processes
- Regular process review and optimization

### 2. Workflow Rule Optimization

- Minimize number of workflow rules
- Use formula fields for calculations
- Avoid complex criteria
- Regular cleanup of unused rules

### 3. Integration Optimization

- Use bulk API operations
- Implement proper caching
- Monitor API limits
- Optimize data synchronization

## Monitoring and Maintenance

### 1. Process Monitoring

- Regular review of process performance
- Monitor process success rates
- Track process execution times
- Identify and resolve bottlenecks

### 2. Workflow Monitoring

- Monitor workflow rule performance
- Track email delivery rates
- Monitor task creation rates
- Identify optimization opportunities

### 3. Integration Monitoring

- Monitor API call success rates
- Track data synchronization performance
- Monitor system response times
- Identify integration issues

## Testing Procedures

### 1. Process Testing

- Test all process scenarios
- Verify field updates
- Test error conditions
- Validate email notifications

### 2. Workflow Testing

- Test all workflow rules
- Verify validation rules
- Test field updates
- Validate email templates

### 3. Integration Testing

- Test all API integrations
- Verify data synchronization
- Test error handling
- Validate performance

## Deployment Checklist

### 1. Pre-Deployment

- [ ] All processes tested
- [ ] All workflow rules tested
- [ ] All integrations tested
- [ ] All email templates reviewed
- [ ] All validation rules reviewed
- [ ] Performance testing completed

### 2. Deployment

- [ ] Deploy processes in order
- [ ] Deploy workflow rules
- [ ] Deploy integrations
- [ ] Deploy email templates
- [ ] Deploy validation rules
- [ ] Verify all components working

### 3. Post-Deployment

- [ ] Monitor system performance
- [ ] Verify all processes working
- [ ] Check email delivery
- [ ] Monitor integration status
- [ ] Gather user feedback
- [ ] Document any issues