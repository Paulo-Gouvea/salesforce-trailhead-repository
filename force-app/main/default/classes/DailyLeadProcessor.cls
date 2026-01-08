public class DailyLeadProcessor implements Schedulable {
    public void execute(SchedulableContext ctx) {
        List<Lead> leadsToUpdate = [SELECT Id, LeadSource FROM Lead WHERE LeadSource = null LIMIT 200];
        List<Lead> updatedLeads = new List<Lead>();
        
        for(Lead l : leadsToUpdate){
            l.LeadSource = 'Dreamforce';
            updatedLeads.add(l);
        }
        
        update updatedLeads;
    }
}