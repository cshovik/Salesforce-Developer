//ques : in change request if ready for review during insert or update then in release auto status update ready for deployment
//new approach we created a new method where we used query logic , which mainly call by both update and insert method , we can seperately write dml 
//for both update and insert in their respective method , but better cleaner approach write query code one time 
public class ChangeRequestTriggerhandler{

   public static void afterInsert(List<Change_Request__c>lstch){
       Set<Id> releaseId = new Set<Id>();
       for(Change_Request__c cr : lstch){
           if(cr.Status__c== 'Ready for Review' && cr.Release__c !=NULL){
           releaseId.add(cr.Release__c);
       
           }
       }
       callreleaseId(releaseId);
   }
   
   public static void afterUpdate(List<Change_Request__c>lstch, Map<Id, Change_Request__c>oldmp){
       Set<Id> releaseId = new Set<Id>();
       for(Change_Request__c cr : lstch){
           Change_Request__c oldch= oldmp.get(cr.Id);
           if(cr.Status__c== 'Ready for Review' && cr.Release__c !=NULL && oldch.Status__c != 'Ready for Review'){
           releaseId.add(cr.Release__c);
       
           }
       }
       callreleaseId(releaseId);
   }
   //share a query statemnet insetead of writing seperate for both after insert and update
   private static void callreleaseId(Set<ID> releaseIDs){
       if(!releaseIDs.isEmpty()){
       
          List<Release__c>lstquery = [
          Select Id, Status__c from Release__c
          Where Id IN :releaseIDs And Status__c != 'Ready for Deployment'
          ];
       
          for(Release__c rc : lstquery){
          rc.Status__c = 'Ready for Deployment';
          }
          
          update lstquery;
          
       }
       
 
   }
   
   
}
