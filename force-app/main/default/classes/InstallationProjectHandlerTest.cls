@isTest
private class InstallationProjectHandlerTest {

    @isTest
    static void testValidProjectDates() {

        Installation_Project__c project =
            new Installation_Project__c(
                Project_Name__c = 'Test Solar Project',
                Start_Date__c = Date.newInstance(2026, 12, 1),
                Expected_Completion_Date__c =
                    Date.newInstance(2026, 12, 20),
                Actual_Completion_Date__c =
                    Date.newInstance(2026, 12, 20)
            );

        Test.startTest();
        insert project;
        Test.stopTest();

        System.assertNotEquals(null, project.Id);
    }

    @isTest
    static void testInvalidExpectedCompletionDate() {

        Installation_Project__c project =
            new Installation_Project__c(
                Project_Name__c = 'Invalid Solar Project',
                Start_Date__c = Date.newInstance(2026, 12, 20),
                Expected_Completion_Date__c =
                    Date.newInstance(2026, 12, 10)
            );

        Test.startTest();

        try {
            insert project;
            System.assert(false, 'Expected validation error.');
        } catch (DmlException e) {
            System.assert(
                e.getMessage().contains(
                    'Expected Completion Date cannot be earlier'
                )
            );
        }

        Test.stopTest();
    }
}