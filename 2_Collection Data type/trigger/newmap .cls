/* When an Account's Rating changes to Hot, update the Description of all its related Contacts to "Priority Customer".

We already solved something similar using Trigger.new and Trigger.oldMap.

Now let's solve it using Trigger.newMap and Trigger.oldMap. */

trigger AccountTrigger on Account (after update) {

    AccountHandler.afterUpdate(
        Trigger.newMap,
        Trigger.oldMap
    );
}

public class AccountHandler {

    public static void afterUpdate(
        Map<Id, Account> newMap,
        Map<Id, Account> oldMap
    ) {

        Set<Id> accountIds = new Set<Id>();

        for(Id accId : newMap.keySet()) {

            Account newAcc = newMap.get(accId);
            Account oldAcc = oldMap.get(accId);

            if(oldAcc.Rating != 'Hot'
               && newAcc.Rating == 'Hot') {

                accountIds.add(accId);
            }
        }

        List<Contact> contacts = [
            SELECT Id, AccountId
            FROM Contact
            WHERE AccountId IN :accountIds
        ];

        for(Contact con : contacts) {

            con.Description = 'Priority Customer';

        }

        if(!contacts.isEmpty()) {
            update contacts;
        }
    }
}
