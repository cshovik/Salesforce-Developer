//Prevent users from deleting an Account if its Rating is Hot.
// in before and after delete trigger.new cant use , only trigger.old , its same as trigger.new just place trigger.old instead of new

trigger AccountTrigger on Account (before delete) {

    AccountHandler.beforeDelete(Trigger.old);

}

public class AccountHandler {

    public static void beforeDelete(List<Account> oldList) {

        for(Account acc : oldList) {

            if(acc.Rating == 'Hot') {

                acc.addError('Hot Accounts cannot be deleted');

            }
        }
    }
}
