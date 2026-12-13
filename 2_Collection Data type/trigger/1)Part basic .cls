trigger AccountTrigger on Account (before insert) {

    for(Account ac : Trigger.new) {

        if(ac.Rating == null) {

            ac.Rating = 'Hot';

        }
    }
}
////////////////////////////////////////////////////////
trigger ContextExampleTrigger on Account (before insert, after insert, after delete) {

    if (Trigger.isBefore) {

        if (Trigger.isInsert) {
            // Before Insert logic
        }

    }
    else if (Trigger.isAfter) {

        if (Trigger.isInsert) {
            // After Insert logic
        }
        else if (Trigger.isDelete) {
            // After Delete logic
        }
    }
}
//or end method under is insert also we can write/////////
if (Trigger.isInsert) {

    if (Trigger.isBefore) {
        // Before Insert
    }
    else if (Trigger.isAfter) {
        // After Insert
    }

}
else if (Trigger.isDelete) {
    // After Delete
}
