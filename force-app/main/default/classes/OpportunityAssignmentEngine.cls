/**
 * @author: Carlos Farias
 */

public without sharing class OpportunityAssignmentEngine {
    
    OpportunityAssignmentService service;

    public OpportunityAssignmentEngine() {
        this.service = new OpportunityAssignmentService();
    }

    public List<OpportunityAssignmentWrapper.Response> assignOpportunity(List<OpportunityAssignmentWrapper.Request> requests) {
        service.handleAssignOpportunity(requests);
    }

}
