# EMI Calculator Lightning Web Component

A comprehensive Lightning Web Component for calculating Equated Monthly Installments (EMI) with integrated Bank Internal Rate of Return (IRR) API support.

## 🚀 Features

- **Accurate EMI Calculation**: Uses standard EMI formula with support for different processing fee types
- **Bank IRR Integration**: Real-time integration with bank APIs to fetch current IRR rates
- **Responsive Design**: Works seamlessly across desktop, tablet, and mobile devices
- **Amortization Schedule**: Detailed month-by-month payment breakdown
- **Input Validation**: Comprehensive validation with user-friendly error messages
- **Professional UI**: Modern, gradient-based design with smooth animations
- **Accessibility**: WCAG compliant with screen reader support
- **Multi-Platform**: Supports App Pages, Home Pages, Record Pages, Flows, and Communities

## 📦 Components Included

### Lightning Web Component
- `emiCalculator.html` - Component template with responsive design
- `emiCalculator.js` - JavaScript controller with calculation logic
- `emiCalculator.css` - Styling with modern gradients and animations
- `emiCalculator.js-meta.xml` - Metadata configuration for platform targeting

### Apex Class
- `BankIRRService.cls` - Server-side integration for bank IRR API calls
- `BankIRRService.cls-meta.xml` - Apex class metadata

## 🛠️ Installation

### Prerequisites
- Salesforce org with Lightning enabled
- Deploy permission or System Administrator access
- Remote Site Settings configured for bank API (if using external API)

### Deployment Steps

1. **Deploy using Salesforce CLI:**
   ```bash
   sfdx force:source:deploy -p force-app/main/default/lwc/emiCalculator
   sfdx force:source:deploy -p force-app/main/default/classes/BankIRRService*
   ```

2. **Deploy using VS Code:**
   - Right-click on the `emiCalculator` folder
   - Select "SFDX: Deploy Source to Org"
   - Repeat for the `BankIRRService` class

3. **Deploy using Change Sets:**
   - Add LWC Bundle: `emiCalculator`
   - Add Apex Class: `BankIRRService`
   - Upload and deploy the change set

## ⚙️ Configuration

### 1. Remote Site Settings (Required for External API)
Navigate to Setup → Security → Remote Site Settings and add:
- **Name**: `Bank_IRR_API`
- **URL**: `https://api.bank.com` (replace with actual bank API URL)
- **Active**: Checked

### 2. Custom Metadata Configuration
For production deployment, configure API settings using Custom Metadata Types:

```apex
// Create Bank_API_Configuration__mdt with fields:
// - API_Endpoint__c (Text)
// - Timeout__c (Number)
// - API_Version__c (Text)
```

### 3. API Key Management
Store API credentials securely using Protected Custom Metadata Types:

```apex
// Create Bank_API_Credentials__mdt with fields:
// - API_Key__c (Text, Protected)
// - Client_ID__c (Text, Protected)
```

## 📱 Usage

### Adding to Lightning Pages

1. **App Builder:**
   - Open Lightning App Builder
   - Edit or create a new page
   - Drag "EMI Calculator" from Custom Components
   - Configure properties in the right panel

2. **Home Page:**
   - Go to Setup → Home Page Layouts
   - Edit desired layout
   - Add the component to any region

3. **Record Page:**
   - Navigate to Object Manager
   - Select object and Lightning Record Pages
   - Edit page and add the component

### Component Properties

| Property | Type | Description | Default |
|----------|------|-------------|---------|
| `title` | String | Component header title | "EMI Calculator" |
| `showAmortizationByDefault` | Boolean | Show amortization on load | false |
| `maxLoanAmount` | Integer | Maximum loan amount (₹) | 10,000,000 |
| `defaultCurrency` | String | Currency for calculations | "INR" |
| `recordContextField` | String | Field for record context | - |
| `autoCalculate` | Boolean | Auto-calculate from context | false |

### Using in Flows

1. Add the component to a Flow Screen
2. Configure input/output variables:
   - **Inputs**: `flowInputLoanAmount`, `flowInputInterestRate`, `flowInputTenure`
   - **Outputs**: `flowOutputEMI`, `flowOutputIRR`

### Public API Methods

```javascript
// Reset the calculator
this.template.querySelector('c-emi-calculator').resetCalculator();

// Get calculation results
const results = this.template.querySelector('c-emi-calculator').getCalculationResults();
```

## 🔧 Customization

### Styling
Modify `emiCalculator.css` to customize:
- Color schemes and gradients
- Typography and spacing
- Responsive breakpoints
- Animation effects

### Business Logic
Update `emiCalculator.js` to modify:
- Calculation formulas
- Validation rules
- Result formatting
- API integration logic

### Bank API Integration
Update `BankIRRService.cls` to:
- Change API endpoints
- Modify request/response formats
- Add authentication methods
- Implement retry logic

## 🧪 Testing

### Unit Tests
```javascript
// Example test for EMI calculation
@IsTest
private class BankIRRServiceTest {
    @IsTest
    static void testEMICalculation() {
        BankIRRService.EMIRequest request = new BankIRRService.EMIRequest(
            1000000, 10.5, 20, 50000, 'amount'
        );
        
        Decimal emi = BankIRRService.calculateEMI(request);
        System.assertNotEquals(null, emi);
        System.assert(emi > 0);
    }
}
```

### Manual Testing Scenarios
1. **Valid Inputs**: Test with realistic loan parameters
2. **Edge Cases**: Zero interest, maximum amounts, minimum tenure
3. **Error Handling**: Invalid inputs, API failures
4. **Responsive Design**: Different screen sizes and orientations
5. **Accessibility**: Screen reader compatibility, keyboard navigation

## 🔒 Security Considerations

### Data Protection
- Input validation prevents injection attacks
- Sensitive API keys stored in protected metadata
- No client-side storage of sensitive data

### API Security
- HTTPS-only API endpoints
- Token-based authentication
- Request/response logging for audit trails

### Access Control
- Respects Salesforce sharing rules
- Component-level permissions via profiles
- Field-level security for related objects

## 🚀 Performance Optimization

### Client-Side
- Debounced input validation
- Lazy loading of amortization data
- Efficient DOM updates

### Server-Side
- Cacheable Apex methods where appropriate
- Efficient API call patterns
- Connection pooling for external APIs

## 🐛 Troubleshooting

### Common Issues

1. **Component Not Visible**
   - Check Lightning policies are enabled
   - Verify user permissions
   - Ensure component is added to page layout

2. **API Errors**
   - Verify Remote Site Settings
   - Check API key configuration
   - Review debug logs for callout issues

3. **Calculation Errors**
   - Validate input parameters
   - Check decimal precision settings
   - Review formula implementation

### Debug Logs
Enable debug logging for:
- `BankIRRService` class
- Lightning components
- API callouts

## 📈 Future Enhancements

### Planned Features
- Multiple currency support
- Loan comparison tools
- Interest rate trends
- Payment schedule exports
- Advanced charting

### Integration Opportunities
- Salesforce Financial Services Cloud
- Third-party financial APIs
- Document generation services
- CRM data synchronization

## 📄 License

This component is provided under the MIT License. See LICENSE file for details.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add/update tests
5. Submit a pull request

## 📞 Support

For technical support or questions:
- Create an issue in the repository
- Contact the development team
- Check Salesforce documentation

## 📚 Additional Resources

- [Lightning Web Components Developer Guide](https://developer.salesforce.com/docs/component-library/documentation/en/lwc)
- [Salesforce DX Developer Guide](https://developer.salesforce.com/docs/atlas.en-us.sfdx_dev.meta/sfdx_dev/)
- [Lightning Design System](https://www.lightningdesignsystem.com/)

---

**Version**: 1.0.0  
**Last Updated**: 2024  
**Salesforce API**: v59.0