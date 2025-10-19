# LOS Demo Org - Deployment Guide

## Overview
This guide will help you deploy the Loan Origination System (LOS) demo to a Salesforce org.

## Prerequisites

### Software Requirements
- ✓ Salesforce CLI (installed)
- ✓ Git (installed)
- ✓ Node.js v18+ (installed)
- ✓ VS Code with Salesforce Extensions (recommended)

### Salesforce Org Requirements
- Salesforce Developer Edition, Scratch Org, or Sandbox
- API access enabled
- Minimum 10 MB storage available

---

## Deployment Steps

### Step 1: Authenticate to Salesforce Org

```bash
# For Developer/Production Org
sf org login web --alias LOS-Demo

# For Scratch Org (if creating new)
sf org create scratch --definition-file config/project-scratch-def.json --alias LOS-Scratch --set-default
```

### Step 2: Deploy Metadata

Navigate to the project directory:
```bash
cd /workspace/salesforce-los-demo/LOS-Demo
```

Deploy all metadata to your org:
```bash
# Deploy to authenticated org
sf project deploy start --target-org LOS-Demo

# Or for scratch org
sf project deploy start --target-org LOS-Scratch
```

**Expected Deployment Time:** 3-5 minutes

### Step 3: Assign Permission Sets (Optional)

If you created custom permission sets:
```bash
sf org assign permset --name LOS_Admin --target-org LOS-Demo
```

### Step 4: Load Sample Data

#### Option A: Using Data Loader
1. Export the CSV files from `/data` folder
2. Open Salesforce Data Loader
3. Import in this order:
   - Loan_Application__c
   - Applicant__c
   - Document__c
   - Credit_Check__c
   - Collateral__c

#### Option B: Using CLI (recommended)
```bash
# Import Loan Applications
sf data import tree --plan data/sample-data-plan.json --target-org LOS-Demo
```

### Step 5: Verify Deployment

1. Open Salesforce org:
```bash
sf org open --target-org LOS-Demo
```

2. Check the following:
   - [ ] Navigate to App Launcher → LOS (if custom app created)
   - [ ] Open Loan Applications tab
   - [ ] Verify sample records are visible
   - [ ] Test creating a new Loan Application
   - [ ] Check related Applicant, Document, Credit Check objects

---

## Post-Deployment Configuration

### Configure Email Templates
1. Navigate to Setup → Email Templates
2. Review pre-deployed templates:
   - Loan Application Confirmation
   - Loan Approved Notification
   - Document Reminder

### Configure Flows
1. Navigate to Setup → Flows
2. Activate the following flows:
   - Loan Application Status Change
   - Credit Check Automation
   - Document Verification Reminder

### Setup Dashboards
1. Navigate to Analytics → Dashboards
2. Create or verify dashboards:
   - Loan Operations Dashboard
   - Executive Summary Dashboard

### Configure List Views
1. Go to Loan Applications tab
2. Create list views:
   - New Applications
   - Pending Approvals
   - Approved This Month
   - Rejected Applications

---

## Data Model Overview

### Custom Objects

**1. Loan Application (Loan_Application__c)**
- Master object for the entire loan process
- Contains loan details, status, amounts, dates
- Parent to Applicants, Documents, Collaterals

**2. Applicant (Applicant__c)**
- Stores applicant personal and financial information
- Master-Detail to Loan Application
- Parent to Credit Checks
- Supports multiple applicants per loan

**3. Credit Check (Credit_Check__c)**
- Tracks credit bureau checks
- Master-Detail to Applicant
- Stores credit scores and bureau information

**4. Document (Document__c)**
- Manages required documentation
- Master-Detail to Loan Application
- Tracks document status and verification

**5. Collateral (Collateral__c)**
- Tracks loan collateral
- Master-Detail to Loan Application
- Stores valuation and verification status

### Key Relationships
```
Loan_Application__c (Parent)
├── Applicant__c (Child, Master-Detail)
│   └── Credit_Check__c (Grandchild, Master-Detail)
├── Document__c (Child, Master-Detail)
└── Collateral__c (Child, Master-Detail)
```

---

## Sample Data Scenarios

### Scenario 1: Approved Home Loan
- **Applicant:** Sarah Johnson
- **Loan Amount:** $250,000
- **Status:** Approved
- **Purpose:** Demonstrate successful loan journey

### Scenario 2: Pending Business Loan
- **Applicant:** ABC Corp
- **Loan Amount:** $150,000
- **Status:** Under Review
- **Purpose:** Show active pipeline

### Scenario 3: Rejected Personal Loan
- **Applicant:** John Doe
- **Loan Amount:** $30,000
- **Status:** Rejected
- **Purpose:** Demonstrate rejection workflow

---

## Automation & Workflows

### Validation Rules
- Loan amount must be positive
- Loan term between 1-360 months
- Approval date required when approved
- Rejection reason required when rejected
- Applicant age must be 18+

### Process Automation
- **Chatter Posts:** Auto-post on status changes
- **Email Alerts:** Notify applicants and loan officers
- **Task Creation:** Auto-create follow-up tasks
- **Field Updates:** Auto-update dates based on status

---

## Security Configuration

### Object-Level Security
Set appropriate CRUD permissions for:
- Loan Officers: Full access
- Credit Analysts: Read/Edit on Credit Checks
- Document Verifiers: Read/Edit on Documents
- Managers: Full access + approval permissions

### Field-Level Security
- **SSN/Tax ID:** Encrypted, restricted access
- **Credit Score:** Visible only to authorized roles
- **Annual Income:** Restricted visibility

### Sharing Rules
- Private sharing model for Loan Applications
- Sharing rules for team-based access
- Manual sharing for external reviewers

---

## Reports & Dashboards Setup

### Pre-built Reports
1. **Loan Applications by Status**
   - Type: Tabular Report
   - Object: Loan Application
   - Group by: Status

2. **Monthly Loan Volume**
   - Type: Summary Report
   - Group by: Application Date (Month)
   - Sum: Loan Amount

3. **Average Processing Time**
   - Type: Summary Report
   - Formula: Approval Date - Application Date
   - Average by: Loan Type

4. **Loan Officer Performance**
   - Type: Matrix Report
   - Rows: Owner
   - Columns: Status
   - Count: Applications

### Dashboard Components
1. **KPI Metrics**
   - Total Applications This Month
   - Approval Rate (%)
   - Average Loan Amount
   - Pipeline Value

2. **Charts**
   - Applications by Loan Type (Pie Chart)
   - Monthly Trend (Line Chart)
   - Applications by Status (Funnel Chart)
   - Top Loan Officers (Horizontal Bar)

---

## Testing the Demo

### Test Case 1: Create New Loan Application
1. Navigate to Loan Applications
2. Click "New"
3. Fill required fields
4. Save record
5. Verify auto-calculated EMI
6. Add applicant
7. Add documents
8. Create credit check

**Expected Result:** All related records created successfully

### Test Case 2: Loan Approval Flow
1. Open existing loan application in "New" status
2. Change status to "Document Collection"
3. Verify Chatter post created
4. Update to "Credit Check"
5. Complete credit check record
6. Update to "Under Review"
7. Change to "Approved"
8. Enter approval date
9. Save

**Expected Result:** Status progresses smoothly with all validations working

### Test Case 3: Validation Rules
1. Try to save loan with negative amount
2. Try to approve without approval date
3. Try to reject without rejection reason
4. Try to add applicant under 18 years

**Expected Result:** All validation rules fire with appropriate error messages

### Test Case 4: Mobile Access
1. Open Salesforce mobile app
2. Navigate to Loan Applications
3. Open a record
4. Update status
5. Add a note

**Expected Result:** Full functionality on mobile

---

## Troubleshooting

### Common Deployment Issues

**Issue 1: Deployment Failed - Invalid Field Reference**
```
Error: Invalid field reference: Loan_Application__c
```
**Solution:** Ensure parent objects are deployed before child objects

**Issue 2: Validation Rule Error**
```
Error: Required fields are missing
```
**Solution:** Check field-level required settings and validation rules

**Issue 3: Data Import Failed**
```
Error: Lookup relationship not found
```
**Solution:** Import parent records before child records

**Issue 4: Flow Not Activating**
```
Error: Flow has validation errors
```
**Solution:** Review flow conditions and field references

### Getting Help
- Check Salesforce Setup Audit Trail for deployment logs
- Review debug logs for runtime errors
- Use Salesforce CLI troubleshooting: `sf deploy metadata report`

---

## Maintenance & Updates

### Regular Maintenance Tasks
- **Weekly:** Review and clean up test data
- **Monthly:** Check storage limits
- **Quarterly:** Review and optimize automation
- **Annually:** Update field-level security settings

### Updating the Demo
1. Pull latest changes from repository
2. Review change set
3. Deploy to sandbox first
4. Test thoroughly
5. Deploy to demo org
6. Refresh sample data if needed

---

## Best Practices

### Demo Org Management
- ✓ Keep sample data realistic but anonymized
- ✓ Create multiple user personas (loan officer, manager, admin)
- ✓ Regularly backup demo data
- ✓ Document any customizations
- ✓ Keep passwords secure

### Performance Optimization
- ✓ Use selective queries in flows
- ✓ Avoid recursive triggers
- ✓ Implement proper indexing on lookup fields
- ✓ Monitor API usage limits

### Data Management
- ✓ Archive old demo records quarterly
- ✓ Maintain 20-30 active demo records
- ✓ Use realistic data that tells a story
- ✓ Include edge cases for robust demos

---

## Appendix

### A. CLI Command Reference

```bash
# Login to org
sf org login web --alias [ORG_ALIAS]

# Deploy metadata
sf project deploy start --target-org [ORG_ALIAS]

# Deploy specific metadata
sf project deploy start --metadata CustomObject:Loan_Application__c

# Retrieve metadata from org
sf project retrieve start --target-org [ORG_ALIAS]

# Open org in browser
sf org open --target-org [ORG_ALIAS]

# Check org limits
sf org display limits --target-org [ORG_ALIAS]

# Export data
sf data export tree --query "SELECT Id, Name, Status__c FROM Loan_Application__c" --output-dir ./data
```

### B. Useful SOQL Queries

```sql
-- Get all loan applications with applicants
SELECT Id, Name, Loan_Amount__c, Status__c, 
       (SELECT First_Name__c, Last_Name__c FROM Applicants__r)
FROM Loan_Application__c

-- Get loans approved this month
SELECT Id, Name, Loan_Amount__c, Approval_Date__c
FROM Loan_Application__c
WHERE Status__c = 'Approved' 
AND Approval_Date__c = THIS_MONTH

-- Get average loan amount by type
SELECT Loan_Type__c, AVG(Loan_Amount__c)
FROM Loan_Application__c
GROUP BY Loan_Type__c
```

### C. API Integration Examples

**REST API - Create Loan Application**
```json
POST /services/data/v59.0/sobjects/Loan_Application__c
{
  "Loan_Amount__c": 250000,
  "Loan_Type__c": "Home Loan",
  "Loan_Term_Months__c": 360,
  "Interest_Rate__c": 6.5,
  "Status__c": "New"
}
```

---

## Support & Resources

### Documentation
- [Salesforce Developer Guide](https://developer.salesforce.com)
- [Salesforce CLI Reference](https://developer.salesforce.com/docs/atlas.en-us.sfdx_cli_reference.meta/sfdx_cli_reference/)
- [Flow Documentation](https://help.salesforce.com/s/articleView?id=sf.flow.htm)

### Training Resources
- Trailhead: Salesforce Platform Basics
- Trailhead: Financial Services Cloud
- Trailhead: Process Automation

### Community
- Salesforce Developer Forums
- Salesforce Stack Exchange
- Trailblazer Community

---

**Document Version:** 1.0  
**Last Updated:** October 2025  
**Maintained By:** LOS Demo Team
