public class AddPrimaryContact implements Queueable {
    private Contact desiredContact;
    private String desiredStateAbrev;
    
    public AddPrimaryContact(Contact contact, String stateAbrev){
        this.desiredContact = contact;
        this.desiredStateAbrev = stateAbrev;
    }
    
    public void execute(QueueableContext context) {
        List<Account> desiredAccounts = [SELECT Id, BillingState FROM Account WHERE BillingState = :desiredStateAbrev LIMIT 200];
        List<Contact> contactsToBeInserted = new List<Contact>();
        
        for(Account acc : desiredAccounts){
            Contact desiredContactClone = desiredContact.clone(false, false, false, false);
  			desiredContactClone.AccountId = acc.Id;
            contactsToBeInserted.add(desiredContactClone);
        }
        
        insert contactsToBeInserted;
    }
}