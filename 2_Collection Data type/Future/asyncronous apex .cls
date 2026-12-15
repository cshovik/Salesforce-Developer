//question , When newly account cretaed update its descption
//trigger method + handlerclass + future class -> future class can be casll through trigger or aura or lwc anyway we can call
//after insert used , bcz for future class id required before save no record id is there , so better after insert , we need to passs id to the future
//class bcz unlike trigger.new future class dont have its just call in handler class , so trigger.new sent to handler and from handler it sent to future
//code is similar to normal apex just @future have to write globally and in parameter premitive data type use , later under method we can create a list using soql and 
//same writing we use in trigger handler apex class like looping the list

Trigger accountrigger on Account(after insert){
       accounthandler.afterInsert(trigger.new);
     
}

public class accounthandler{
       public static void afterInsert(List<Account> lst){
       Set<Id> st = new Set<Id>();
  
       for(Account acc: lst){
          st. add(acc.Id);
        }
       futureAccount.descUpdate(st);
      }

}


public class futureAccount{
      //Set<Id>-> in parameter only premitice datatype or collection of premitive data type can use , cannot use Set<Account> like this
     @Future 
     public static void descUpdate(Set<Id> accId){

       List<Account>lst =[
           Select Id From account
           Where Id IN: accId
       ];

       For(Account acc: lst){
           Acc.Description ='Processed Successfully';
           

       }

       update lst;
     }


}
