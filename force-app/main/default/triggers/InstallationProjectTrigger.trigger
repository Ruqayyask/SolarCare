trigger InstallationProjectTrigger on Installation_Project__c (
    before insert,
    before update
) {
    InstallationProjectHandler.validateProjectDates(
        Trigger.new
    );
}