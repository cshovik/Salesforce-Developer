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
