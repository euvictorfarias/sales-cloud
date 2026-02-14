/**
 * @author: Carlos Farias
 */

public virtual inherited sharing class OpportunityAssignmentService {
    
    OpportunityRepository opportunityRepository;

    public OpportunityAssignmentService() {
        this.opportunityRepository = new OpportunityRepository();
    }


    public void handleAssignOpportunity(List<OpportunityAssignmentWrapper.Request> requests) {

        List<OpportunityAssignmentWrapper.Response> responses = new List<OpportunityAssignmentWrapper.Response>();

        if(requests == null || requests.isEmpty()) {
            
            OpportunityAssignmentWrapper.Response response = new OpportunityAssignmentWrapper.Response();
            response.success = false;
            response.message = 'Requests can not be null.';
            responses.add(response);

            return responses;

        }

        Map<String, OpportunityAssignmentWrapper.Response> responsesByOpportunityId = 
            new OpportunityAssignmentWrapper.Response();

        List<String> opportunityIdsToSearch = new List<String>();

        for(OpportunityAssignmentWrapper.Request request : requests) {

            String opportunityId = request.opportunityIdToAssign;
            OpportunityAssignmentWrapper.Response response = new OpportunityAssignmentWrapper.Response();

            if(!isId(opportunityId) || opportunityId.getSObjectType() == Opportunity.SObjectType) {

                response.success = false;
                response.message = 'Opportunity Id to Assign can not be null or malformed.';
                responses.add(response);

                continue;

            }
            
            opportunityIdsToSearch.add(opportunityId);
            responsesByOpportunityId.put(opportunityId, response);    
            
        }
        
        List<Opportunity> opportunities = opportunityRepository.findByOpportunityIds(request.opportunityIdsToSearch);

        for(Opportunity opportunity : opportunities) {

            String runValidationsStatus = isValidAssignmentRules(opportunity);

            if(runValidationsStatus != 'Success') {

                OpportunityAssignmentWrapper.Response response = responsesByOpportunityId.get(opportunity.Id);
                response.success = false;
                response.message = runValidationsStatus;
                responses.add(response);

                responsesByOpportunityId.remove(opportunity.Id);

            }

            // Determine Best Woner

            // Apply Owner

        }
        

    }


    // Validator Class (OpportunityAssignmentValidator)
    private String isValidAssignmentRules(Opportunity opportunity) {

        if(opportunity.StageName == 'Closed Won' || opportunity.StageName == 'Closed Lost') {
            return 'Closed Opportunities cannot be reassigned.';
        }

        if(opportunity.Amount == null || opportunity.Amount <= 0) {
            return 'Opportunity must have a valid Amount.';
        }

        return 'Success';
        
    }

    // ID Class (Ids)

    public static Boolean isId(String inputString) {

        if(String.isBlank(inputString)) {
            return false;
        }

        Boolean isId = true;

        try {
            Id myId = inputString;
        } 
        catch(System.StringException e) {
            isId = false;
        }

        return isId;

    }

}
