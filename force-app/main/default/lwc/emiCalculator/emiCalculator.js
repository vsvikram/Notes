import { LightningElement, track, api } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import getBankIRR from '@salesforce/apex/BankIRRService.getBankIRR';
import calculateEMI from '@salesforce/apex/BankIRRService.calculateEMI';

export default class EmiCalculator extends LightningElement {
    // Input Properties
    @track loanAmount = '';
    @track interestRate = '';
    @track loanTenure = '';
    @track processingFee = '';
    @track processingFeeType = 'amount';

    // Result Properties
    @track monthlyEMI = '';
    @track totalInterest = '';
    @track totalAmount = '';
    @track bankIRR = '';

    // UI State Properties
    @track showResults = false;
    @track showAmortization = false;
    @track isCalculating = false;
    @track errorMessage = '';
    @track amortizationData = [];

    // Configuration
    processingFeeOptions = [
        { label: 'Fixed Amount', value: 'amount' },
        { label: 'Percentage', value: 'percentage' }
    ];

    amortizationColumns = [
        { label: 'Month', fieldName: 'month', type: 'number' },
        { label: 'Opening Balance', fieldName: 'openingBalance', type: 'currency' },
        { label: 'EMI', fieldName: 'emi', type: 'currency' },
        { label: 'Principal', fieldName: 'principal', type: 'currency' },
        { label: 'Interest', fieldName: 'interest', type: 'currency' },
        { label: 'Closing Balance', fieldName: 'closingBalance', type: 'currency' }
    ];

    // Bank IRR API Configuration
    bankApiEndpoint = 'https://api.bank.com/v1/irr'; // Replace with actual bank API endpoint
    apiKey = 'YOUR_API_KEY'; // Replace with actual API key

    // Input Event Handlers
    handleLoanAmountChange(event) {
        this.loanAmount = event.target.value;
        this.clearResults();
    }

    handleInterestRateChange(event) {
        this.interestRate = event.target.value;
        this.clearResults();
    }

    handleLoanTenureChange(event) {
        this.loanTenure = event.target.value;
        this.clearResults();
    }

    handleProcessingFeeChange(event) {
        this.processingFee = event.target.value;
        this.clearResults();
    }

    handleProcessingFeeTypeChange(event) {
        this.processingFeeType = event.target.value;
        this.clearResults();
    }

    // Utility Methods
    clearResults() {
        this.showResults = false;
        this.showAmortization = false;
        this.errorMessage = '';
        this.bankIRR = '';
    }

    validateInputs() {
        const errors = [];

        if (!this.loanAmount || parseFloat(this.loanAmount) <= 0) {
            errors.push('Please enter a valid loan amount greater than 0');
        }

        if (!this.interestRate || parseFloat(this.interestRate) <= 0) {
            errors.push('Please enter a valid interest rate greater than 0');
        }

        if (!this.loanTenure || parseFloat(this.loanTenure) <= 0) {
            errors.push('Please enter a valid loan tenure greater than 0');
        }

        if (parseFloat(this.interestRate) > 50) {
            errors.push('Interest rate seems unusually high. Please verify.');
        }

        if (parseFloat(this.loanTenure) > 50) {
            errors.push('Loan tenure seems unusually high. Please verify.');
        }

        return errors;
    }

    formatCurrency(amount) {
        return new Intl.NumberFormat('en-IN', {
            style: 'currency',
            currency: 'INR',
            minimumFractionDigits: 0,
            maximumFractionDigits: 0
        }).format(amount).replace('₹', '');
    }

    // Main Calculation Methods
    calculateEMI() {
        try {
            this.isCalculating = true;
            this.errorMessage = '';

            // Validate inputs
            const validationErrors = this.validateInputs();
            if (validationErrors.length > 0) {
                this.errorMessage = validationErrors.join('. ');
                this.isCalculating = false;
                return;
            }

            // Convert inputs to numbers
            const principal = parseFloat(this.loanAmount);
            const annualRate = parseFloat(this.interestRate);
            const tenureYears = parseFloat(this.loanTenure);
            
            // Calculate monthly interest rate and number of months
            const monthlyRate = annualRate / (12 * 100);
            const numberOfMonths = tenureYears * 12;

            // EMI Calculation using the standard formula
            // EMI = [P x R x (1+R)^N] / [(1+R)^N-1]
            let emi;
            if (monthlyRate === 0) {
                // If interest rate is 0, EMI is simply principal divided by months
                emi = principal / numberOfMonths;
            } else {
                const numerator = principal * monthlyRate * Math.pow((1 + monthlyRate), numberOfMonths);
                const denominator = Math.pow((1 + monthlyRate), numberOfMonths) - 1;
                emi = numerator / denominator;
            }

            // Calculate totals
            const totalPayment = emi * numberOfMonths;
            const totalInterestPayment = totalPayment - principal;

            // Calculate processing fee
            let processingFeeAmount = 0;
            if (this.processingFee) {
                if (this.processingFeeType === 'percentage') {
                    processingFeeAmount = (parseFloat(this.processingFee) / 100) * principal;
                } else {
                    processingFeeAmount = parseFloat(this.processingFee);
                }
            }

            // Update results
            this.monthlyEMI = this.formatCurrency(emi);
            this.totalInterest = this.formatCurrency(totalInterestPayment);
            this.totalAmount = this.formatCurrency(totalPayment + processingFeeAmount);

            // Generate amortization schedule
            this.generateAmortizationSchedule(principal, monthlyRate, numberOfMonths, emi);

            this.showResults = true;
            this.showAmortization = true;

            this.showToast('Success', 'EMI calculated successfully!', 'success');

        } catch (error) {
            this.errorMessage = 'Error calculating EMI: ' + error.message;
            console.error('EMI Calculation Error:', error);
        } finally {
            this.isCalculating = false;
        }
    }

    generateAmortizationSchedule(principal, monthlyRate, numberOfMonths, emi) {
        const schedule = [];
        let remainingBalance = principal;

        for (let month = 1; month <= numberOfMonths; month++) {
            const interestPayment = remainingBalance * monthlyRate;
            const principalPayment = emi - interestPayment;
            remainingBalance = remainingBalance - principalPayment;

            // Ensure remaining balance doesn't go negative due to rounding
            if (remainingBalance < 0) {
                remainingBalance = 0;
            }

            schedule.push({
                id: month,
                month: month,
                openingBalance: parseFloat((remainingBalance + principalPayment).toFixed(2)),
                emi: parseFloat(emi.toFixed(2)),
                principal: parseFloat(principalPayment.toFixed(2)),
                interest: parseFloat(interestPayment.toFixed(2)),
                closingBalance: parseFloat(remainingBalance.toFixed(2))
            });
        }

        // Show only first 12 months by default to avoid overwhelming UI
        this.amortizationData = schedule.slice(0, 12);
    }

    // Bank IRR API Integration
    async getBankIRR() {
        try {
            this.isCalculating = true;
            this.errorMessage = '';

            // Validate inputs first
            const validationErrors = this.validateInputs();
            if (validationErrors.length > 0) {
                this.errorMessage = validationErrors.join('. ');
                this.isCalculating = false;
                return;
            }

            // Prepare API request payload
            const requestPayload = {
                loanAmount: parseFloat(this.loanAmount),
                interestRate: parseFloat(this.interestRate),
                tenureYears: parseFloat(this.loanTenure),
                processingFee: this.processingFee ? parseFloat(this.processingFee) : 0,
                processingFeeType: this.processingFeeType
            };

            // Make API call to bank IRR service
            const response = await this.callBankIRRAPI(requestPayload);
            
            if (response && response.irr) {
                this.bankIRR = parseFloat(response.irr).toFixed(2);
                this.showToast('Success', 'Bank IRR retrieved successfully!', 'success');
            } else {
                throw new Error('Invalid response from bank IRR API');
            }

        } catch (error) {
            this.errorMessage = 'Error retrieving Bank IRR: ' + error.message;
            console.error('Bank IRR API Error:', error);
            this.showToast('Error', 'Failed to retrieve Bank IRR', 'error');
        } finally {
            this.isCalculating = false;
        }
    }

    async callBankIRRAPI(payload) {
        try {
            // Create EMI request object for Apex call
            const emiRequest = {
                loanAmount: payload.loanAmount,
                interestRate: payload.interestRate,
                tenureYears: payload.tenureYears,
                processingFee: payload.processingFee || 0,
                processingFeeType: payload.processingFeeType || 'amount'
            };

            // Call Apex method to get Bank IRR
            const response = await getBankIRR({ request: emiRequest });
            
            if (response.success) {
                return {
                    irr: response.irr,
                    status: response.status,
                    message: response.message
                };
            } else {
                throw new Error(response.message || 'Bank IRR API call failed');
            }

        } catch (error) {
            console.error('Bank API Error:', error);
            throw new Error('Bank API service unavailable: ' + error.message);
        }
    }

    // Mock IRR calculation for demonstration
    calculateInternalRateOfReturn(payload) {
        // This is a simplified IRR calculation for demonstration
        // In real implementation, this would come from the bank's API
        const { loanAmount, interestRate, tenureYears, processingFee, processingFeeType } = payload;
        
        let totalFees = processingFee || 0;
        if (processingFeeType === 'percentage') {
            totalFees = (processingFee / 100) * loanAmount;
        }

        // Simple IRR approximation considering processing fees
        const effectiveRate = (interestRate + (totalFees / loanAmount) * (12 / tenureYears));
        
        return Math.min(effectiveRate * 1.05, 50); // Cap at 50% for realistic values
    }

    // Toast notification helper
    showToast(title, message, variant) {
        const event = new ShowToastEvent({
            title: title,
            message: message,
            variant: variant
        });
        this.dispatchEvent(event);
    }

    // Public API for parent components
    @api
    resetCalculator() {
        this.loanAmount = '';
        this.interestRate = '';
        this.loanTenure = '';
        this.processingFee = '';
        this.processingFeeType = 'amount';
        this.clearResults();
    }

    @api
    getCalculationResults() {
        if (!this.showResults) {
            return null;
        }

        return {
            monthlyEMI: this.monthlyEMI,
            totalInterest: this.totalInterest,
            totalAmount: this.totalAmount,
            bankIRR: this.bankIRR,
            amortizationSchedule: this.amortizationData
        };
    }
}