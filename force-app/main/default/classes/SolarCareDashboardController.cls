public with sharing class SolarCareDashboardController {

    public class ProjectSummary {
        @AuraEnabled public Integer totalProjects { get; set; }
        @AuraEnabled public Integer planningProjects { get; set; }
        @AuraEnabled public Integer inProgressProjects { get; set; }
        @AuraEnabled public Integer completedProjects { get; set; }
    }

    @AuraEnabled(cacheable=true)
    public static ProjectSummary getProjectSummary() {

        ProjectSummary summary = new ProjectSummary();

        summary.totalProjects = 0;
        summary.planningProjects = 0;
        summary.inProgressProjects = 0;
        summary.completedProjects = 0;

        summary.totalProjects = [
            SELECT COUNT()
            FROM Installation_Project__c
        ];

        List<AggregateResult> results = [
            SELECT Project_Status__c status, COUNT(Id) projectCount
            FROM Installation_Project__c
            GROUP BY Project_Status__c
        ];

        for (AggregateResult result : results) {

            String status = (String) result.get('status');
            Integer countValue = (Integer) result.get('projectCount');

            if (status == 'Planning') {
                summary.planningProjects = countValue;
            } else if (status == 'In Progress') {
                summary.inProgressProjects = countValue;
            } else if (status == 'Completed') {
                summary.completedProjects = countValue;
            }
        }

        return summary;
    }
}