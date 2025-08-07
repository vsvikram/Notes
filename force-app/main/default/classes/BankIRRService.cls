/**
 * @description Service class for integrating with Bank IRR API
 * @author Salesforce Developer
 * @date 2024
 */
public with sharing class BankIRRService {
    
    // Custom metadata for API configuration
    private static final String API_ENDPOINT = getBankAPIEndpoint();
    private static final String API_KEY = getBankAPIKey();
    private static final Integer TIMEOUT = 30000; // 30 seconds
    
    /**
     * @description Wrapper class for EMI calculation request
     */
    public class EMIRequest {
        public Decimal loanAmount;
        public Decimal interestRate;
        public Decimal tenureYears;
        public Decimal processingFee;
        public String processingFeeType;
        
        public EMIRequest(Decimal loanAmount, Decimal interestRate, Decimal tenureYears, 
                         Decimal processingFee, String processingFeeType) {
            this.loanAmount = loanAmount;
            this.interestRate = interestRate;
            this.tenureYears = tenureYears;
            this.processingFee = processingFee;
            this.processingFeeType = processingFeeType;
        }
    }
    
    /**
     * @description Wrapper class for Bank IRR API response
     */
    public class BankIRRResponse {
        public Decimal irr;
        public String status;
        public String message;
        public String errorCode;
        public Boolean success;
        
        public BankIRRResponse() {
            this.success = false;
        }
    }
    
    /**
     * @description Get Bank IRR from external API
     * @param request EMI calculation parameters
     * @return BankIRRResponse containing IRR and status
     */
    @AuraEnabled(cacheable=false)
    public static BankIRRResponse getBankIRR(EMIRequest request) {
        BankIRRResponse response = new BankIRRResponse();
        
        try {
            // Validate input parameters
            if (!validateEMIRequest(request)) {
                response.message = 'Invalid input parameters provided';
                response.errorCode = 'INVALID_INPUT';
                return response;
            }
            
            // Check if remote site settings are configured
            if (String.isBlank(API_ENDPOINT)) {
                throw new BankIRRException('Bank API endpoint not configured');
            }
            
            // Make HTTP callout to bank API
            HttpResponse httpResponse = makeAPICallout(request);
            
            if (httpResponse.getStatusCode() == 200) {
                response = parseBankAPIResponse(httpResponse.getBody());
            } else {
                response.message = 'Bank API returned error: ' + httpResponse.getStatus();
                response.errorCode = 'API_ERROR_' + httpResponse.getStatusCode();
            }
            
        } catch (BankIRRException e) {
            response.message = e.getMessage();
            response.errorCode = 'BANK_IRR_ERROR';
            System.debug(LoggingLevel.ERROR, 'Bank IRR Error: ' + e.getMessage());
        } catch (Exception e) {
            response.message = 'Unexpected error occurred while fetching Bank IRR';
            response.errorCode = 'SYSTEM_ERROR';
            System.debug(LoggingLevel.ERROR, 'System Error in getBankIRR: ' + e.getMessage());
        }
        
        return response;
    }
    
    /**
     * @description Calculate EMI using standard formula (fallback method)
     * @param request EMI calculation parameters
     * @return Calculated EMI amount
     */
    @AuraEnabled(cacheable=false)
    public static Decimal calculateEMI(EMIRequest request) {
        try {
            if (!validateEMIRequest(request)) {
                throw new BankIRRException('Invalid EMI calculation parameters');
            }
            
            Decimal principal = request.loanAmount;
            Decimal annualRate = request.interestRate;
            Decimal tenureYears = request.tenureYears;
            
            // Calculate monthly interest rate
            Decimal monthlyRate = annualRate / (12 * 100);
            Decimal numberOfMonths = tenureYears * 12;
            
            Decimal emi;
            if (monthlyRate == 0) {
                // If interest rate is 0, EMI is simply principal divided by months
                emi = principal / numberOfMonths;
            } else {
                // EMI = [P x R x (1+R)^N] / [(1+R)^N-1]
                Decimal factor = Math.pow((1 + monthlyRate), numberOfMonths.intValue());
                Decimal numerator = principal * monthlyRate * factor;
                Decimal denominator = factor - 1;
                emi = numerator / denominator;
            }
            
            return emi.setScale(2);
            
        } catch (Exception e) {
            throw new BankIRRException('Error calculating EMI: ' + e.getMessage());
        }
    }
    
    /**
     * @description Validate EMI request parameters
     * @param request EMI request to validate
     * @return true if valid, false otherwise
     */
    private static Boolean validateEMIRequest(EMIRequest request) {
        if (request == null) return false;
        if (request.loanAmount == null || request.loanAmount <= 0) return false;
        if (request.interestRate == null || request.interestRate < 0) return false;
        if (request.tenureYears == null || request.tenureYears <= 0) return false;
        if (request.loanAmount > 100000000) return false; // 10 crore limit
        if (request.interestRate > 50) return false; // 50% rate limit
        if (request.tenureYears > 50) return false; // 50 year limit
        
        return true;
    }
    
    /**
     * @description Make HTTP callout to bank IRR API
     * @param request EMI request parameters
     * @return HttpResponse from bank API
     */
    private static HttpResponse makeAPICallout(EMIRequest request) {
        Http http = new Http();
        HttpRequest httpRequest = new HttpRequest();
        
        // Set request parameters
        httpRequest.setEndpoint(API_ENDPOINT);
        httpRequest.setMethod('POST');
        httpRequest.setHeader('Content-Type', 'application/json');
        httpRequest.setHeader('Accept', 'application/json');
        httpRequest.setTimeout(TIMEOUT);
        
        // Add authentication if API key is available
        if (String.isNotBlank(API_KEY)) {
            httpRequest.setHeader('Authorization', 'Bearer ' + API_KEY);
        }
        
        // Prepare request body
        Map<String, Object> requestBody = new Map<String, Object>{
            'loanAmount' => request.loanAmount,
            'interestRate' => request.interestRate,
            'tenureYears' => request.tenureYears,
            'processingFee' => request.processingFee,
            'processingFeeType' => request.processingFeeType,
            'currency' => 'INR',
            'requestTimestamp' => DateTime.now().getTime()
        };
        
        httpRequest.setBody(JSON.serialize(requestBody));
        
        return http.send(httpRequest);
    }
    
    /**
     * @description Parse bank API response
     * @param responseBody JSON response from bank API
     * @return Parsed BankIRRResponse
     */
    private static BankIRRResponse parseBankAPIResponse(String responseBody) {
        BankIRRResponse response = new BankIRRResponse();
        
        try {
            Map<String, Object> responseMap = (Map<String, Object>) JSON.deserializeUntyped(responseBody);
            
            if (responseMap.containsKey('irr')) {
                response.irr = Decimal.valueOf(String.valueOf(responseMap.get('irr')));
                response.success = true;
            }
            
            if (responseMap.containsKey('status')) {
                response.status = String.valueOf(responseMap.get('status'));
            }
            
            if (responseMap.containsKey('message')) {
                response.message = String.valueOf(responseMap.get('message'));
            }
            
            if (responseMap.containsKey('errorCode')) {
                response.errorCode = String.valueOf(responseMap.get('errorCode'));
                response.success = false;
            }
            
        } catch (Exception e) {
            response.message = 'Error parsing bank API response';
            response.errorCode = 'PARSE_ERROR';
            System.debug(LoggingLevel.ERROR, 'Parse Error: ' + e.getMessage());
        }
        
        return response;
    }
    
    /**
     * @description Get bank API endpoint from custom metadata or settings
     * @return API endpoint URL
     */
    private static String getBankAPIEndpoint() {
        // In real implementation, fetch from Custom Metadata Type or Custom Settings
        // For demo purposes, returning a placeholder
        try {
            // Example: Query custom metadata type
            // Bank_API_Configuration__mdt apiConfig = Bank_API_Configuration__mdt.getInstance('Default');
            // return apiConfig.API_Endpoint__c;
            
            return 'https://api.bank.com/v1/irr'; // Placeholder
        } catch (Exception e) {
            System.debug(LoggingLevel.WARN, 'Could not retrieve API endpoint: ' + e.getMessage());
            return null;
        }
    }
    
    /**
     * @description Get bank API key from custom settings or protected custom metadata
     * @return API key for authentication
     */
    private static String getBankAPIKey() {
        // In real implementation, fetch from Protected Custom Metadata Type or Custom Settings
        // Never hardcode API keys in code
        try {
            // Example: Query protected custom metadata type
            // Bank_API_Credentials__mdt apiCreds = Bank_API_Credentials__mdt.getInstance('Default');
            // return apiCreds.API_Key__c;
            
            return null; // Return null for demo - API key should be configured
        } catch (Exception e) {
            System.debug(LoggingLevel.WARN, 'Could not retrieve API key: ' + e.getMessage());
            return null;
        }
    }
    
    /**
     * @description Mock implementation for testing/demo purposes
     * @param request EMI request parameters
     * @return Mock BankIRRResponse
     */
    @TestVisible
    private static BankIRRResponse getMockBankIRR(EMIRequest request) {
        BankIRRResponse response = new BankIRRResponse();
        
        try {
            // Simulate processing delay
            Long startTime = DateTime.now().getTime();
            
            // Calculate a mock IRR based on input parameters
            Decimal baseRate = request.interestRate;
            Decimal processingFeeImpact = 0;
            
            if (request.processingFee != null && request.processingFee > 0) {
                if (request.processingFeeType == 'percentage') {
                    processingFeeImpact = request.processingFee;
                } else {
                    // Convert fixed fee to percentage impact
                    processingFeeImpact = (request.processingFee / request.loanAmount) * 100;
                }
            }
            
            // Mock IRR calculation with some variance
            Decimal mockIRR = baseRate + processingFeeImpact * 0.5 + Math.random() * 2;
            
            response.irr = mockIRR.setScale(2);
            response.status = 'success';
            response.message = 'IRR calculated successfully (mock)';
            response.success = true;
            
        } catch (Exception e) {
            response.message = 'Mock IRR calculation failed';
            response.errorCode = 'MOCK_ERROR';
        }
        
        return response;
    }
    
    /**
     * @description Custom exception for Bank IRR operations
     */
    public class BankIRRException extends Exception {}
}