#!/bin/bash

# LOS Demo Setup Script
# This script helps automate the setup of the Loan Origination System demo

echo "🏦 Loan Origination System Demo Setup"
echo "======================================"
echo ""

# Check if Salesforce CLI is installed
if ! command -v sfdx &> /dev/null; then
    echo "❌ Salesforce CLI (sfdx) is not installed."
    echo "Please install it from: https://developer.salesforce.com/tools/sfdxcli"
    exit 1
fi

echo "✅ Salesforce CLI found"
echo ""

# Check if user is authenticated
if ! sfdx force:org:list &> /dev/null; then
    echo "❌ No authenticated Salesforce orgs found."
    echo "Please run: sfdx force:auth:web:login"
    exit 1
fi

echo "✅ Authenticated Salesforce org found"
echo ""

# Create project structure
echo "📁 Creating project structure..."
mkdir -p force-app/main/default/objects
mkdir -p force-app/main/default/flows
mkdir -p force-app/main/default/classes
mkdir -p force-app/main/default/triggers
mkdir -p force-app/main/default/permissionsets
mkdir -p force-app/main/default/reports
mkdir -p force-app/main/default/dashboards
mkdir -p data
mkdir -p scripts

echo "✅ Project structure created"
echo ""

# Create manifest file
echo "📋 Creating package.xml..."
cat > manifest/package.xml << EOF
<?xml version="1.0" encoding="UTF-8"?>
<Package xmlns="http://soap.sforce.com/2006/04/metadata">
    <types>
        <members>Loan_Application__c</members>
        <members>Borrower__c</members>
        <members>Property__c</members>
        <members>Loan_Product__c</members>
        <members>Credit_Report__c</members>
        <members>Document__c</members>
        <name>CustomObject</name>
    </types>
    <types>
        <members>LoanApplicationService</members>
        <members>CreditBureauService</members>
        <members>DocumentManagementService</members>
        <name>ApexClass</name>
    </types>
    <types>
        <members>Lead_to_Application_Conversion</members>
        <members>Application_Status_Change</members>
        <name>Flow</name>
    </types>
    <types>
        <members>LOS_Loan_Officer</members>
        <members>LOS_Underwriter</members>
        <members>LOS_Branch_Manager</members>
        <name>PermissionSet</name>
    </types>
    <version>58.0</version>
</Package>
EOF

echo "✅ Package.xml created"
echo ""

# Create deployment script
echo "🚀 Creating deployment script..."
cat > scripts/deploy.sh << 'EOF'
#!/bin/bash

echo "🚀 Deploying LOS system to Salesforce..."

# Deploy metadata
echo "📦 Deploying custom objects and fields..."
sfdx force:source:deploy -p force-app/main/default

# Run tests
echo "🧪 Running tests..."
sfdx force:apex:test:run -c

# Assign permission sets
echo "👥 Assigning permission sets..."
sfdx force:user:permset:assign -n LOS_Loan_Officer
sfdx force:user:permset:assign -n LOS_Underwriter
sfdx force:user:permset:assign -n LOS_Branch_Manager

# Import sample data
echo "📊 Importing sample data..."
sfdx force:data:tree:import -p data/sample-data.json

echo "✅ LOS system deployed successfully!"
echo ""
echo "🎯 Next steps:"
echo "1. Review the setup guide: docs/setup-guide.md"
echo "2. Follow the demo script: docs/demo-script.md"
echo "3. Test all functionality before presenting"
echo ""
EOF

chmod +x scripts/deploy.sh

echo "✅ Deployment script created"
echo ""

# Create sample data JSON
echo "📊 Creating sample data JSON..."
cat > data/sample-data.json << 'EOF'
{
  "records": [
    {
      "attributes": {
        "type": "Loan_Product__c"
      },
      "Product_Name__c": "Conventional 30-Year Fixed",
      "Product_Code__c": "CONV30",
      "Product_Type__c": "Conventional",
      "Interest_Rate_Type__c": "Fixed",
      "Min_Loan_Amount__c": 50000,
      "Max_Loan_Amount__c": 2000000,
      "Min_Credit_Score__c": 620,
      "Max_LTV__c": 95,
      "Max_DTI__c": 43,
      "Min_Term__c": 180,
      "Max_Term__c": 360,
      "Interest_Rate__c": 6.5,
      "Active__c": true
    },
    {
      "attributes": {
        "type": "Loan_Product__c"
      },
      "Product_Name__c": "FHA 30-Year Fixed",
      "Product_Code__c": "FHA30",
      "Product_Type__c": "FHA",
      "Interest_Rate_Type__c": "Fixed",
      "Min_Loan_Amount__c": 50000,
      "Max_Loan_Amount__c": 1000000,
      "Min_Credit_Score__c": 580,
      "Max_LTV__c": 96.5,
      "Max_DTI__c": 50,
      "Min_Term__c": 180,
      "Max_Term__c": 360,
      "Interest_Rate__c": 6.25,
      "Active__c": true
    }
  ]
}
EOF

echo "✅ Sample data JSON created"
echo ""

# Create validation script
echo "🔍 Creating validation script..."
cat > scripts/validate.sh << 'EOF'
#!/bin/bash

echo "🔍 Validating LOS system setup..."

# Check if custom objects exist
echo "📋 Checking custom objects..."
sfdx force:data:soql:query -q "SELECT Id, Name FROM CustomObject WHERE DeveloperName IN ('Loan_Application__c', 'Borrower__c', 'Property__c')" -t

# Check if permission sets exist
echo "👥 Checking permission sets..."
sfdx force:data:soql:query -q "SELECT Id, Name FROM PermissionSet WHERE Name LIKE 'LOS_%'" -t

# Check if flows exist
echo "🔄 Checking flows..."
sfdx force:data:soql:query -q "SELECT Id, MasterLabel FROM Flow WHERE MasterLabel LIKE '%Application%'" -t

echo "✅ Validation complete!"
EOF

chmod +x scripts/validate.sh

echo "✅ Validation script created"
echo ""

# Create README for scripts
echo "📖 Creating scripts README..."
cat > scripts/README.md << 'EOF'
# LOS Demo Scripts

## Available Scripts

### deploy.sh
Deploys the complete LOS system to your Salesforce org.
```bash
./scripts/deploy.sh
```

### validate.sh
Validates that the LOS system is properly set up.
```bash
./scripts/validate.sh
```

## Prerequisites

- Salesforce CLI (sfdx) installed
- Authenticated Salesforce org
- Admin access to the org

## Usage

1. Run the deployment script to set up the system
2. Run the validation script to verify everything is working
3. Follow the demo script to present the system

## Troubleshooting

If you encounter issues:
1. Check that you're authenticated: `sfdx force:org:list`
2. Verify you have admin access
3. Check the debug logs: `sfdx force:apex:log:tail`
4. Review the setup guide for manual steps
EOF

echo "✅ Scripts README created"
echo ""

# Create final summary
echo "🎉 LOS Demo Setup Complete!"
echo "=========================="
echo ""
echo "📁 Project Structure:"
echo "├── docs/           # Complete documentation"
echo "├── data/           # Sample data and CSV files"
echo "├── scripts/        # Deployment and validation scripts"
echo "├── force-app/      # Salesforce metadata"
echo "└── manifest/       # Package manifest"
echo ""
echo "🚀 Quick Start:"
echo "1. Run: ./scripts/deploy.sh"
echo "2. Run: ./scripts/validate.sh"
echo "3. Follow: docs/demo-script.md"
echo ""
echo "📚 Documentation:"
echo "- Setup Guide: docs/setup-guide.md"
echo "- Demo Script: docs/demo-script.md"
echo "- Data Model: docs/data-model.md"
echo "- Technical Docs: docs/technical-docs.md"
echo ""
echo "🎯 Ready to demo! Good luck with your presentation!"
echo ""