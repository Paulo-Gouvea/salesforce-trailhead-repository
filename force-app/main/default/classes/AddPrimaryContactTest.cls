@IsTest
private class AddPrimaryContactTest {
	@TestSetup
    static void setup(){
     	List<Account> desiredAccounts = new List<Account>();
        
        for(Integer i = 0; i < 100; i++){
            Account acc = new Account(name = 'Conta ' + i);
            
            if(i < 50){
                acc.BillingState = 'NY';
            }else if(i >= 50){
                acc.BillingState = 'CA';
            }
            
            desiredAccounts.add(acc);
        }
        
        insert desiredAccounts;
    }
    
    @isTest
    static void AddPrimaryContactTestExecuteTest(){
        Contact con = new Contact(LastName = 'qqq');
        AddPrimaryContact add = new AddPrimaryContact(con, 'CA');
        Test.startTest();
        System.enqueueJob(add);
        Test.stopTest();
        List<Account> desiredAccounts = [SELECT Id FROM Account WHERE BillingState = 'CA'];
        List<Contact> desiredAccountsIdsFromContacts = [SELECT AccountId FROM Contact];
        
        Set<Id> AccountsIds = new Set<Id>();
        Set<Id> AccountsIdsFromContacts = new Set<Id>();
        
        for(Account acc : desiredAccounts){
            AccountsIds.add(acc.Id);
        }
        
        for(Contact cont : desiredAccountsIdsFromContacts){
            AccountsIdsFromContacts.add(cont.AccountId);
        }
        
        System.debug('AccountsIds ===> ' +AccountsIds);
        System.debug('AccountsIdsFromContacts ===> ' +AccountsIdsFromContacts);
        
        System.assertEquals(true, AccountsIds.equals(AccountsIdsFromContacts));
    }
}