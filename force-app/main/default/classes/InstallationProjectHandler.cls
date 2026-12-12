public class InstallationProjectHandler {

    public static void validateProjectDates(
        List<Installation_Project__c> projects
    ) {
        for (Installation_Project__c project : projects) {

            if (project.Start_Date__c != null &&
                project.Expected_Completion_Date__c != null &&
                project.Expected_Completion_Date__c <
                project.Start_Date__c) {

                project.addError(
                    'Expected Completion Date cannot be earlier than Start Date.'
                );
            }

            if (project.Start_Date__c != null &&
                project.Actual_Completion_Date__c != null &&
                project.Actual_Completion_Date__c <
                project.Start_Date__c) {

                project.addError(
                    'Actual Completion Date cannot be earlier than Start Date.'
                );
            }
        }
    }
}