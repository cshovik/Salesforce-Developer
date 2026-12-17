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
