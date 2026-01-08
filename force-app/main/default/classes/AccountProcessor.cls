public class AccountProcessor {
    @future
    public static void countContacts(List<Id> AccountsIds){
        List<Account> desiredAccounts = [SELECT Id, Number_Of_Contacts__c FROM Account WHERE Id IN :AccountsIds];
        List<Contact> desiredContacts = [SELECT Id, AccountId FROM Contact WHERE AccountId IN :AccountsIds];
        Map<Id, Account> accountIdXNumberOfContactsMap = new Map<Id, Account>();
        
        for(Contact c : desiredContacts){
            if(!accountIdXNumberOfContactsMap.containsKey(c.AccountId)){
                accountIdXNumberOfContactsMap.put(c.AccountId, new Account(Id = c.AccountId, Number_Of_Contacts__c = 1));
            } else {
				accountIdXNumberOfContactsMap.get(c.AccountId).Number_Of_Contacts__c = accountIdXNumberOfContactsMap.get(c.AccountId).Number_Of_Contacts__c + 1;
            }
        }
        
        update accountIdXNumberOfContactsMap.values();
    }
}