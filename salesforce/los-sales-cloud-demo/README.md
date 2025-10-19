# LOS Sales Cloud Demo

A Salesforce Sales Cloud scratch-org demo showcasing a simplified Loan Origination System (LOS):
- Custom `Loan__c` object with fields
- Sales Process and Path on Opportunity
- LOS Lightning App and Tab
- Permission Set for access
- Seed script for demo data

## Prerequisites
- Node.js and npm
- Salesforce CLI (`sf`) v2+
- A Dev Hub org authenticated in the CLI

## Quick Start

```bash
# From repo root
cd salesforce/los-sales-cloud-demo

# (one-time) Authenticate Dev Hub if not already
sf org login web -d -a devhub

# Create and prepare the scratch org
./scripts/create_scratch.sh

# Or full setup + open org
./scripts/setup.sh
```

## What this deploys
- `Loan__c` with fields: `Borrower__c`, `Loan_Amount__c`, `Loan_Purpose__c`, `Status__c`
- Opportunity Stage value additions: Application Submitted, Underwriting, Approved
- Sales Process `LOS_Sales_Process` and Path `LOS Path`
- Record Type `LOS Opportunity`
- Lightning App `LOS Demo` with navigation tabs (Accounts, Contacts, Opportunities, Loans)
- Permission Set `LOS Demo`

## Demo Flow (example)
1. In the `LOS Demo` app, open Opportunities and create a new one with type `LOS Opportunity`.
2. Follow the Path across `Application Submitted` → `Underwriting` → `Approved` → `Closed Won`.
3. Use the `Loans` tab to review seeded `Loan__c` records linked to Accounts.

## Notes
- Scripts assume an org alias `los_demo`.
- Adjust scratch org duration by setting `DAYS=xx ./scripts/create_scratch.sh`.
