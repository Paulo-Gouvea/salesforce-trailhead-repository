@IsTest
private class DailyLeadProcessorTest {
    public static String CRON_EXP = '0 0 0 15 3 ? 2042';
    
	@TestSetup
    static void setup(){
     	List<Lead> desiredLeads = new List<Lead>();
        
        for(Integer i = 0; i < 200; i++){
			Lead newLead = new Lead(LeadSource = null, LastName = 'Mr. ' + i, Company = 'Company ' +i);
            desiredLeads.add(newLead);
        }
        
        insert desiredLeads;
    }
    
    @isTest
    static void testDailyLeadProcessorScheduleTest(){
        Test.startTest();
        String jobId = System.schedule('ScheduledAPexTest', CRON_EXP, new DailyLeadProcessor());
        Test.stopTest();
        
        System.assertEquals(200, [SELECT count() FROM Lead WHERE LeadSource = 'Dreamforce']);
    }
}