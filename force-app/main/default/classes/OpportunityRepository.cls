/**
 * @author: Carlos Farias
 */

public virtual inherited sharing class OpportunityRepository {
    
    virtual 
    public List<Opportunity> findByOpportunityIds(List<String> opportunityIds) {
        return [
            SELECT Id, OwnerId, StageName, Amount, AccountId
            FROM Opportunity
            WHERE Id IN :opportunityIds
        ];
    }

}
