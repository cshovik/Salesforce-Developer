//Child->Parent
trigger DescTrigger on Contact (after insert) {
    DescHandeler.afterInsert(Trigger.new);
}

public class DescHandeler {
    public static void afterInsert(List<Contact> lst) {
        Map<Id, Account> acctoupdate = new Map<Id, Account>(); //here map used becasue multiple contact can have same account so no duplicate , record id same

        for (Contact con : lst) {
            if (con.AccountId != null) {
                Account acc = new Account(Id = con.AccountId, Description = 'New Contact Added', phone = con.phone) ;// similar field type  we can use con.field 
                acctoupdate.put(con.AccountId, acc);// from child we can only access parent id, not other field , for otehr field we need to search soql
            }
        }

        if (!acctoupdate.isEmpty()) {
            update acctoupdate.values();
        }
    }
}
//---------------------------------------------------------------------------------------------------------------------------
//Parant->child
/* oh so for child to parent without query we can update the field because we know parent id , only soql require when we have to read the parent child , but from parent to child we cannot directly update the field becsaue we dont know child id , 
so like in child to parent we write id= con.Account id  but similary we cannot write from parent to child Contact con= new Contact(id = acc.conatctId) becasue child id not stored in parent object , 
so for updating any child field from parent we need to access the id first using soql 
*/
public static void afterUpdate(List<Account> lst) {
    // 1. Collect Account IDs (just like your if (con.AccountId != null) step!)
    Set<Id> accIds = new Set<Id>();
    for (Account acc : lst) {
        accIds.add(acc.Id);
    }

    // 2. Fetch the child Contacts using SOQL (only extra step!)
    List<Contact> conList = [SELECT Id, Description FROM Contact WHERE AccountId IN :accIds];//here we need to fetch conatct id first cant write id= acc.ContactId like we did in child->parant

    // 3. Loop through the Contacts and change the field
    for (Contact con : conList) {
        con.Description = 'Parent Account Updated';
    }

    // 4. Bulk update (exact same ending!)
    if (!conList.isEmpty()) {
        update conList;
    }
}
//--------------------------------------------------------------------------------------------------------------
trigger AccountTrigger on Account (after insert) {
    AccountHandler.afterInsert(Trigger.new);
}

public class AccountHandler {
    public static void afterInsert(List<Account> accList) {
        List<Contact> conToInsert = new List<Contact>(); //here list used becasue one acount can have multiple contact and everyone diffrent record id , so no duplicay

        for (Account acc : accList) {
            Contact con = new Contact(
                LastName  = acc.Name + ' Default Contact', // Required field on Contact
                AccountId = acc.Id                          // Links new Contact to the Parent Account!
            );
            conToInsert.add(con);
        }

        if (!conToInsert.isEmpty()) {
            insert conToInsert;
        }
    }
}

/*1. Query existing children using the Parent IDs
    List<Contact> conList = [SELECT Id, Phone, AccountId FROM Contact WHERE AccountId IN :changedAccIds]; */
