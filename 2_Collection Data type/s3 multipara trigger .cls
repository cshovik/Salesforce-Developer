/*A company wants to automate Opportunity management.

Requirement 1: Before Insert

When a new Opportunity is created:

If Amount is blank, set Amount to 1000.
If Amount is already entered, don't change it.

Requirement 2: Before Update

If an Opportunity is already Closed Won:

Prevent users from changing its Stage to another value.
Display an error message using addError().

Requirement 3: After Insert

When a new Opportunity is created directly with Stage = Closed Won:

Update its related Account's Rating to Hot.

Requirement 4: After Update

When an existing Opportunity's Stage changes to Closed Won:

Update its related Account's Rating to Hot.
If the Stage hasn't changed, don't update the Account.
#####################################################################
*/
trigger Opportunitytrigger on Opportunity(before insert, after insert , before update, after update){

        if(Trigger.isBefore){
               if(Trigger.isInsert){
                       opportunityHandler.beforeInsert(Trigger.new);
                 }
                else if(trigger.isUpdate){
                      opportunityHandler.beforeupdate(Trigger.new, Trigger.oldMap);
                }

        } 


        if(Trigger.isAfter){
               if(Trigger.isInsert){
                       opportunityHandler.afterInsert(Trigger.new);
                 }
                else if(trigger.isUpdate){
                       opportunityHandler.afterupdate(Trigger.new,Trigger.oldMap);      
                }

        } 
}
public class opportunityHandler{
    public static void beforeInsert(List<Opportunity>lst){
             for(opportunity opp : lst){
                 if(opp.Amount == Null){
                   opp.Amount = 1000;
                 }
               }

         }


     public static void beforeUpdate(List<Opportunity>lst, Map<Id,Opportunity>mp){

                for(Opportunity opp : lst){
                    Opportunity oldopp = mp.get(opp.Id);
                    if(oldopp.stageName == 'Closed Won' && opp.stageName != 'Closed Won' ){

                      opp.addError('Changing state not possible');
                    }


                } 
                
     }

     public static void afterInsert(List<Opportunity>lst){
                Map<Id, Account> mapacc = new Map<Id, Account>();
                for(Opportunity opp : lst){

                    if(opp.stagename == 'Closed Won' && opp.AccountId != NULL){

                        Account acc = new Account(Id = opp.AccountId, Rating = 'Hot');
                        mapacc.put(opp.AccountId, acc);                      

                      }
                 }

                 if(!mapacc.isEmpty()){
                    update mapacc.values();
                 }
     }


     public static void afterUpdate(List<Opportunity>lst, Map<Id, Opportunity>mp){
            Map<Id, Account> mpacc = new Map<Id, Account>();
              for(Opportunity opp :lst){
                 Opportunity oldopp = mp.get(opp.ID);
                 if(oldopp.stageName != 'closed Won' &&  opp.AccountId != NULL && opp.stageName == 'closed Won'){

                   Account acc = new Account(Id = opp.AccountId, Rating ='Hot');
                   mpacc.put(opp.AccountId, acc);
                    
                 } 
    
              }
                if(!mpacc.isEmpty()){
                update mpacc.values();
                }

     }



}
