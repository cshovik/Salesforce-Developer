//trigger using trigger handeler

trigger AccountTrigger on Account (before insert) {

    AccountHandler.beforeInsert(Trigger.new); //new account sent to the hendeler class

}
//just logic written in apex class instead of trigger class

public class AccountHandler {
      //create list of the new accoount send from trigger.new 
    public static void beforeInsert(List<Account> lst) {

        for(Account ac : lst) {

            if(ac.Rating == null) {

                ac.Rating = 'Hot';

            }
        }
    }
}
//its handelre class auto update all the logic in salesforce , dont need to return back to trigger class again
