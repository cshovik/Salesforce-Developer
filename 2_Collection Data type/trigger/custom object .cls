// Exact same code as your Contact -> Account screenshot, just custom API names!
trigger DescTrigger on Transaction__c (after insert) {
    DescHandeler.afterInsert(Trigger.new);
}

public class DescHandeler {
    public static void afterInsert(List<Transaction__c> lst) {
        Map<Id, Bank_Account__c> acctoupdate = new Map<Id, Bank_Account__c>();

        for (Transaction__c con : lst) {
            if (con.Bank_Account__c != null) {
                Bank_Account__c acc = new Bank_Account__c(
                    Id = con.Bank_Account__c, 
                    Description__c = 'New Contact Added'
                );
                acctoupdate.put(con.Bank_Account__c, acc);
            }
        }

        if (!acctoupdate.isEmpty()) {
            update acctoupdate.values();
        }
    }
}
