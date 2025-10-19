// Sample seeding for LOS demo
Account a = new Account(Name='Acme Borrowers');
insert a;

Opportunity o = new Opportunity(
    Name = 'Acme Loan Application',
    StageName = 'Application Submitted',
    CloseDate = Date.today().addDays(30),
    Amount = 250000
);
insert o;

Loan__c loan = new Loan__c(
    Borrower__c = a.Id,
    Loan_Amount__c = 250000,
    Loan_Purpose__c = 'Purchase',
    Status__c = 'Submitted'
);
insert loan;
