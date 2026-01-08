@IsTest
private class LeadProcessorTest {
	@TestSetup
    static void setup(){
     	List<Lead> desiredLeads = new List<Lead>();
        
        for(Integer i = 0; i < 200; i++){
            desiredLeads.add(new Lead(LeadSource = 'Web', LastName = 'Boxer', Company = 'Farmers Coop. of Florida'));
        }
        
        insert desiredLeads;
    }
    
    @isTest
    static void testLeadProcessorBatch(){
        Test.startTest();
        LeadProcessor lp = new LeadProcessor();
        Id batchId = Database.executeBatch(lp);
        Test.stopTest();
        
        System.assertEquals(200, [SELECT count() FROM Lead WHERE LeadSource = 'Dreamforce']);
    }
}