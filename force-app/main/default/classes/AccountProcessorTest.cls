@IsTest
private class AccountProcessorTest {
    @IsTest
    static void countContactsTest(){
        Account acc1 = new Account(Name = 'acc1', Number_Of_Contacts__c = 0);
        Account acc2 = new Account(Name = 'acc2', Number_Of_Contacts__c = 0);
        
        List<Account> desiredAccounts = new List<Account>();
        
        desiredAccounts.add(acc1);
        desiredAccounts.add(acc2);
        
        insert desiredAccounts;
        
        Contact con1 = new Contact(LastName = 'qqq', AccountId = acc1.Id);
        Contact con2 = new Contact(LastName = 'xxx', AccountId = acc1.Id);
        Contact con3 = new Contact(LastName = 'ccc', AccountId = acc1.Id);
        Contact con4 = new Contact(LastName = 'vvv', AccountId = acc2.Id);
        Contact con5 = new Contact(LastName = 'bbb', AccountId = acc2.Id);
        
        List<Contact> desiredContact = new List<Contact>();
        
        desiredContact.add(con1);
        desiredContact.add(con2);
        desiredContact.add(con3);
        desiredContact.add(con4);
        desiredContact.add(con5);
        
        insert desiredContact;
        
        List<Id> desiredIds = new List<Id>();
        
        desiredIds.add(acc1.Id);
        desiredIds.add(acc2.Id);
        
        Test.startTest();
        	AccountProcessor.countContacts(desiredIds);
        Test.stopTest();
        
        List<Account> updatedAccounts = [SELECT Number_Of_Contacts__c FROM Account WHERE Number_Of_Contacts__c > 0];
        
        System.debug('updatedAccounts ===> ' + updatedAccounts);
        System.debug('updatedAccounts.size() ===> ' + updatedAccounts.size());
        
        System.assertEquals(2, updatedAccounts.size());
    }
}