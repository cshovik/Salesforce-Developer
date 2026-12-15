//Bacth dont need trigger becasue it execute bulk amount of data in a batch  , so use query to search data 
//start->execute->finish

public class AccountBatch implements Database.Batchable<SObject> {

    public Database.QueryLocator start(
        Database.BatchableContext bc
    ) {

        return Database.getQueryLocator(
            'SELECT Id, Rating FROM Account'
        );
    }

    public void execute(
        Database.BatchableContext bc,
        List<SObject> scope
    ) {

        List<Account> accList = new List<Account>();

        for(SObject obj : scope) {

            Account acc = (Account)obj; // here sobject generic term used thatswhy casting used , we can use account contact anything istead of sobject

            acc.Rating = 'Hot';

            accList.add(acc);
        }

        update accList;
    }

    public void finish(
        Database.BatchableContext bc
    ) {

        System.debug('Batch completed');

    }
}
//run - we can perform this in schedule apex for schduling the event
Database.executeBatch(new AccountBatch(), 200);   //its just like queue apex-  System.enqueueJob(new AccountQueueable());
