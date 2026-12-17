//When Account created create contact also

public class AccountHandler {

    public static void afterInsert(List<Account> lst) {

        List<Contact> contactsToInsert = new List<Contact>();

        for(Account acc : lst) {

            Contact con = new Contact(
                LastName = 'Default Contact',
                AccountId = acc.Id,
                Description = 'Automatically Created'
            );

            contactsToInsert.add(con);
        }

        if(!contactsToInsert.isEmpty()) {
            insert contactsToInsert;
        }
    }
}
//-------------------------------------------------------------------------------------------------------------------
// Ques- Whenever an Account's Rating changes to Hot, update the Description of all its related Contacts to: Priority Customer

trigger AccountTrigger on Account (after update) {

    AccountHandler.afterUpdate(
        Trigger.new,
        Trigger.oldMap
    );
}
public class AccountHandler {

    public static void afterUpdate(
        List<Account> lst,
        Map<Id, Account> oldMap
    ) {

        Set<Id> accountIds = new Set<Id>();

        // Step 1: Find Accounts whose Rating changed to Hot
        for(Account acc : lst) {

            Account oldAcc = oldMap.get(acc.Id);

            if(oldAcc.Rating != 'Hot'
               && acc.Rating == 'Hot') {

                accountIds.add(acc.Id);
            }
        }

        // Step 2: Retrieve related Contacts
        List<Contact> contactsToUpdate = [
            SELECT Id, AccountId
            FROM Contact
            WHERE AccountId IN :accountIds
        ];

        // Step 3: Update Contact descriptions
        for(Contact con : contactsToUpdate) {

            con.Description = 'Priority Customer';

        }

        // Step 4: Save changes
        if(!contactsToUpdate.isEmpty()) {

            update contactsToUpdate;
        }
    }
}
