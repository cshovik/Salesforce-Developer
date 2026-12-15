//QuesA company wants to prevent duplicate Contact email addresses
//Hint: lst is the trigger.new record  , lstemail = old record with duplicate email, emailset= new email  from new record
//existing email = old duplicate email from old recrd, seenEmail take emptry string same as emailset , but it is used for duplicate email inserting used

trigger conEmail on Contact (before insert) {

    conEmailhandler.beforeinsert(Trigger.new);

}
public class conEmailhandler {

    public static void beforeinsert(List<Contact> lst) {

        Set<String> emailSet = new Set<String>();

        // Step 1: Collect incoming emails
        for(Contact con : lst) {
            // same as If( con.Email !=Null){} is not black cover white space empmty colon just
            
            if(String.isNotBlank(con.Email)) {

                emailSet.add(con.Email.trim().toLowerCase()); // Same as eamilSet.add(con.Email) .trim amd .lowecasr trimming extra space and lower

            }
        }

        // Step 2: Find existing Contacts
        Set<String> existingEmail = new Set<String>();

        if(!emailSet.isEmpty()) {

            List<Contact> lstemail = [
                SELECT Id, Email
                FROM Contact
                WHERE Email IN :emailSet
            ];                // query which is similar email and save the record in lstemail, this is old list 

            for(Contact existingCon : lstemail) {

                existingEmail.add(
                    existingCon.Email.trim().toLowerCase()       //store the email from  from the lstemai into the the existingEmail set
                );
            }
        }

        // Step 3: Check both types of duplicates
        Set<String> seenEmail = new Set<String>();

        for(Contact con : lst) {

            if(String.isNotBlank(con.Email)) {

                String cleanEmail =
                    con.Email.trim().toLowerCase();

                if(existingEmail.contains(cleanEmail)) {

                    con.addError(
                        'Contact with this email already exists'         //check with exiting email
                    );
                }
                  
                if(seenEmail.contains(cleanEmail)) {

                    con.addError(
                        'Duplicate email in this batch'   //duplicate email during inserting conatct
                    );

                } else {

                    seenEmail.add(cleanEmail);

                }
            }
        }
    }
}
