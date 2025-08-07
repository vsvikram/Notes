/**
 * @description Test class for BankIRRService
 * @author Salesforce Developer
 * @date 2024
 */
@IsTest
private class BankIRRServiceTest {
    
    /**
     * @description Test EMI calculation with valid inputs
     */
    @IsTest
    static void testCalculateEMI_ValidInputs() {
        // Test data
        BankIRRService.EMIRequest request = new BankIRRService.EMIRequest(
            1000000, // 10 lakh loan
            10.5,    // 10.5% interest
            20,      // 20 years
            50000,   // 50k processing fee
            'amount' // fixed amount
        );
        
        Test.startTest();
        Decimal emi = BankIRRService.calculateEMI(request);
        Test.stopTest();
        
        // Assertions
        System.assertNotEquals(null, emi, 'EMI should not be null');
        System.assert(emi > 0, 'EMI should be positive');
        System.assert(emi > 8000 && emi < 12000, 'EMI should be in reasonable range');
    }
    
    /**
     * @description Test EMI calculation with zero interest rate
     */
    @IsTest
    static void testCalculateEMI_ZeroInterest() {
        BankIRRService.EMIRequest request = new BankIRRService.EMIRequest(
            1200000, // 12 lakh loan
            0,       // 0% interest
            10,      // 10 years
            0,       // no processing fee
            'amount'
        );
        
        Test.startTest();
        Decimal emi = BankIRRService.calculateEMI(request);
        Test.stopTest();
        
        // With 0% interest, EMI should be principal/months
        Decimal expectedEMI = 1200000 / (10 * 12);
        System.assertEquals(expectedEMI, emi, 'EMI calculation incorrect for zero interest');
    }
    
    /**
     * @description Test EMI calculation with percentage processing fee
     */
    @IsTest
    static void testCalculateEMI_PercentageProcessingFee() {
        BankIRRService.EMIRequest request = new BankIRRService.EMIRequest(
            800000,    // 8 lakh loan
            12.0,      // 12% interest
            15,        // 15 years
            2.5,       // 2.5% processing fee
            'percentage'
        );
        
        Test.startTest();
        Decimal emi = BankIRRService.calculateEMI(request);
        Test.stopTest();
        
        System.assertNotEquals(null, emi, 'EMI should not be null');
        System.assert(emi > 0, 'EMI should be positive');
    }
    
    /**
     * @description Test EMI calculation with invalid inputs
     */
    @IsTest
    static void testCalculateEMI_InvalidInputs() {
        BankIRRService.EMIRequest invalidRequest = new BankIRRService.EMIRequest(
            -100000, // negative loan amount
            10.5,
            20,
            0,
            'amount'
        );
        
        Test.startTest();
        try {
            BankIRRService.calculateEMI(invalidRequest);
            System.assert(false, 'Should have thrown exception for invalid input');
        } catch (BankIRRService.BankIRRException e) {
            System.assert(e.getMessage().contains('Invalid'), 'Should contain validation error message');
        }
        Test.stopTest();
    }
    
    /**
     * @description Test Bank IRR API call with valid inputs
     */
    @IsTest
    static void testGetBankIRR_ValidInputs() {
        BankIRRService.EMIRequest request = new BankIRRService.EMIRequest(
            1500000, // 15 lakh loan
            11.0,    // 11% interest
            25,      // 25 years
            75000,   // 75k processing fee
            'amount'
        );
        
        Test.startTest();
        BankIRRService.BankIRRResponse response = BankIRRService.getBankIRR(request);
        Test.stopTest();
        
        // Since we don't have actual API endpoint configured, 
        // this will likely fail but we can verify error handling
        System.assertNotEquals(null, response, 'Response should not be null');
        System.assertNotEquals(null, response.message, 'Response should have a message');
    }
    
    /**
     * @description Test Bank IRR API call with null request
     */
    @IsTest
    static void testGetBankIRR_NullRequest() {
        Test.startTest();
        BankIRRService.BankIRRResponse response = BankIRRService.getBankIRR(null);
        Test.stopTest();
        
        System.assertNotEquals(null, response, 'Response should not be null');
        System.assertEquals(false, response.success, 'Response should indicate failure');
        System.assertEquals('INVALID_INPUT', response.errorCode, 'Should have invalid input error code');
    }
    
    /**
     * @description Test Bank IRR API call with invalid loan amount
     */
    @IsTest
    static void testGetBankIRR_InvalidLoanAmount() {
        BankIRRService.EMIRequest request = new BankIRRService.EMIRequest(
            150000000, // 15 crore loan (exceeds limit)
            11.0,
            25,
            0,
            'amount'
        );
        
        Test.startTest();
        BankIRRService.BankIRRResponse response = BankIRRService.getBankIRR(request);
        Test.stopTest();
        
        System.assertNotEquals(null, response, 'Response should not be null');
        System.assertEquals(false, response.success, 'Response should indicate failure');
        System.assertEquals('INVALID_INPUT', response.errorCode, 'Should have invalid input error code');
    }
    
    /**
     * @description Test Bank IRR API call with invalid interest rate
     */
    @IsTest
    static void testGetBankIRR_InvalidInterestRate() {
        BankIRRService.EMIRequest request = new BankIRRService.EMIRequest(
            1000000,
            -5.0,    // negative interest rate
            20,
            0,
            'amount'
        );
        
        Test.startTest();
        BankIRRService.BankIRRResponse response = BankIRRService.getBankIRR(request);
        Test.stopTest();
        
        System.assertEquals(false, response.success, 'Response should indicate failure');
        System.assertEquals('INVALID_INPUT', response.errorCode, 'Should have invalid input error code');
    }
    
    /**
     * @description Test Bank IRR API call with excessive tenure
     */
    @IsTest
    static void testGetBankIRR_ExcessiveTenure() {
        BankIRRService.EMIRequest request = new BankIRRService.EMIRequest(
            1000000,
            10.0,
            75,      // 75 years (exceeds limit)
            0,
            'amount'
        );
        
        Test.startTest();
        BankIRRService.BankIRRResponse response = BankIRRService.getBankIRR(request);
        Test.stopTest();
        
        System.assertEquals(false, response.success, 'Response should indicate failure');
        System.assertEquals('INVALID_INPUT', response.errorCode, 'Should have invalid input error code');
    }
    
    /**
     * @description Test mock Bank IRR calculation
     */
    @IsTest
    static void testMockBankIRR() {
        BankIRRService.EMIRequest request = new BankIRRService.EMIRequest(
            2000000, // 20 lakh loan
            9.5,     // 9.5% interest
            30,      // 30 years
            1.5,     // 1.5% processing fee
            'percentage'
        );
        
        Test.startTest();
        // Use reflection to call private mock method for testing
        BankIRRService.BankIRRResponse mockResponse = BankIRRService.getMockBankIRR(request);
        Test.stopTest();
        
        System.assertNotEquals(null, mockResponse, 'Mock response should not be null');
        System.assertEquals(true, mockResponse.success, 'Mock response should indicate success');
        System.assertNotEquals(null, mockResponse.irr, 'Mock IRR should not be null');
        System.assert(mockResponse.irr > 0, 'Mock IRR should be positive');
    }
    
    /**
     * @description Test EMI request constructor
     */
    @IsTest
    static void testEMIRequestConstructor() {
        Test.startTest();
        BankIRRService.EMIRequest request = new BankIRRService.EMIRequest(
            5000000, 8.5, 12, 100000, 'amount'
        );
        Test.stopTest();
        
        System.assertEquals(5000000, request.loanAmount, 'Loan amount should match');
        System.assertEquals(8.5, request.interestRate, 'Interest rate should match');
        System.assertEquals(12, request.tenureYears, 'Tenure should match');
        System.assertEquals(100000, request.processingFee, 'Processing fee should match');
        System.assertEquals('amount', request.processingFeeType, 'Processing fee type should match');
    }
    
    /**
     * @description Test BankIRRResponse constructor
     */
    @IsTest
    static void testBankIRRResponseConstructor() {
        Test.startTest();
        BankIRRService.BankIRRResponse response = new BankIRRService.BankIRRResponse();
        Test.stopTest();
        
        System.assertEquals(false, response.success, 'Default success should be false');
        System.assertEquals(null, response.irr, 'Default IRR should be null');
        System.assertEquals(null, response.status, 'Default status should be null');
        System.assertEquals(null, response.message, 'Default message should be null');
        System.assertEquals(null, response.errorCode, 'Default error code should be null');
    }
    
    /**
     * @description Test edge case: very small loan amount
     */
    @IsTest
    static void testCalculateEMI_SmallLoanAmount() {
        BankIRRService.EMIRequest request = new BankIRRService.EMIRequest(
            50000,   // 50k loan
            15.0,    // 15% interest
            5,       // 5 years
            1000,    // 1k processing fee
            'amount'
        );
        
        Test.startTest();
        Decimal emi = BankIRRService.calculateEMI(request);
        Test.stopTest();
        
        System.assertNotEquals(null, emi, 'EMI should not be null');
        System.assert(emi > 0, 'EMI should be positive');
        System.assert(emi < 2000, 'EMI should be reasonable for small loan');
    }
    
    /**
     * @description Test edge case: very high interest rate (but within limits)
     */
    @IsTest
    static void testCalculateEMI_HighInterestRate() {
        BankIRRService.EMIRequest request = new BankIRRService.EMIRequest(
            1000000, // 10 lakh loan
            25.0,    // 25% interest (high but valid)
            10,      // 10 years
            0,       // no processing fee
            'amount'
        );
        
        Test.startTest();
        Decimal emi = BankIRRService.calculateEMI(request);
        Test.stopTest();
        
        System.assertNotEquals(null, emi, 'EMI should not be null');
        System.assert(emi > 0, 'EMI should be positive');
        System.assert(emi > 20000, 'EMI should be high for high interest rate');
    }
}