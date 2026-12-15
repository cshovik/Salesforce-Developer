// in queue we can perform any trigger event not like future whenere only after event better , because here we casn use not premetive data type like List<account> , contact

Trigger accountTrigger on Account(afterInsert){
         AccountHandler.afterInsert(Trigger.new);
        
}

public class AccountHandler {

    public static void afterInsert(List<Account> lst) {

        System.enqueueJob(new AccountQueueable(lst)); // for executing 

    }
}
public class AccountQueueable implements Queueable {

    private List<Account> accList;

    // Constructor
    public AccountQueueable(List<Account> lst) {
        accList = lst;
    }

    // Execute method
    public void execute(QueueableContext context) {

        for(Account acc : accList) {
            acc.Description = 'Processed Successfully';
        }

        if(!accList.isEmpty()) {
            update accList;
        }
    }
}
