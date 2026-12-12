@isTest
private class SolarCareDashboardControllerTest {

    @isTest
    static void testProjectSummary() {

        List<Installation_Project__c> projects =
            new List<Installation_Project__c>();

        projects.add(new Installation_Project__c(
            Project_Name__c = 'Planning Test Project',
            Project_Status__c = 'Planning'
        ));

        projects.add(new Installation_Project__c(
            Project_Name__c = 'Ongoing Test Project',
            Project_Status__c = 'In Progress'
        ));

        projects.add(new Installation_Project__c(
            Project_Name__c = 'Completed Test Project',
            Project_Status__c = 'Completed'
        ));

        insert projects;

        Test.startTest();

        SolarCareDashboardController.ProjectSummary result =
            SolarCareDashboardController.getProjectSummary();

        Test.stopTest();

        System.assertEquals(3, result.totalProjects);
        System.assertEquals(1, result.planningProjects);
        System.assertEquals(1, result.inProgressProjects);
        System.assertEquals(1, result.completedProjects);
    }
}