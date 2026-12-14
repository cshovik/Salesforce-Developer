//ques : When a Contact is created, update its related Account's Description to New Contact Added.
//Trigger event: After insert becasue of child class update, use map becasue multiple contact create for same account , but account id is same
//so use map for not duplicating account when storring bulk account and perform dml to update in bulkidfication

Trigger DescTrigger on Contact(after insert){​‌

         DescHandeler.afterInsert(Trigger.new);

}
public class DescHandeler {

    public static void afterInsert(List<Contact> lst) {

        Map<Id, Account> acctoupdate = new Map<Id, Account>();

        for(Contact con : lst) {

          //  during contact creation if anyone dont select account , then it is null
            if(con.AccountId != null) {

                Account acc = new Account(
                    Id = con.AccountId,
                    Description = 'New Contact Added'
                );

                acctoupdate.put(con.AccountId, acc);
            }
        }

        if(!acctoupdate.isEmpty()) {
            update acctoupdate.values();
        }
    }
}
//-------------------------------------------------------------------------------------------------------
//When a Contact is created, update its parent Account's Description to "New Contact Added", only if the Account's Rating is Hot.
Trigger Dectoupdate on Contact(after insert){
         deschandler.afterinsert(Trigger.new);       
}
public class deschandler {

    public static void afterinsert(List<Contact> lst) {

        Set<Id> setacc = new Set<Id>();

        // Step 1: Collect Account IDs
        for(Contact con : lst) {

            if(con.AccountId != null) {

                setacc.add(con.AccountId);

            }
        }

        // Step 2: Query Hot Accounts
        List<Account> accList = [
            SELECT Id, Rating
            FROM Account
            WHERE Id IN :setacc
            AND Rating = 'Hot'
        ];

       
     //acc refer to accList so when acc.desc update its auto update in accList , so new accList2 create to store the updated version, directly can update the accList     
        for(Account acc : accList) {

            acc.Description = 'New Contact Added';
       }

        // Step 4: Update Accounts
        if(!accList.isEmpty()) {

            update accList;

        }
    }
}
