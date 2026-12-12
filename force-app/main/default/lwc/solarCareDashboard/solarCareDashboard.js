import { LightningElement, wire } from 'lwc';
import getProjectSummary from '@salesforce/apex/SolarCareDashboardController.getProjectSummary';

export default class SolarCareDashboard extends LightningElement {
    summary;
    error;

    @wire(getProjectSummary)
    wiredSummary({ data, error }) {
        if (data) {
            this.summary = data;
            this.error = undefined;
        } else if (error) {
            this.error = error.body?.message || 'Unable to load project summary.';
            this.summary = undefined;
        }
    }

    get hasData() {
        return this.summary !== undefined;
    }
}