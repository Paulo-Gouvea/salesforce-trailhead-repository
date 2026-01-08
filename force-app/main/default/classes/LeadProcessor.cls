public class LeadProcessor implements Database.Batchable<sObject> {
    public Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator(
            'SELECT Id FROM Lead'
        );
    }
    public void execute(Database.BatchableContext bc, List<Lead> records){
        List<Lead> updatedLeads = new List<Lead>();
        
        for(Lead l : records){
            l.LeadSource = 'Dreamforce';
            updatedLeads.add(l);
        }
        
        update updatedLeads;
    }
    public void finish(Database.BatchableContext bc){
        // execute any post-processing operations
    }
}