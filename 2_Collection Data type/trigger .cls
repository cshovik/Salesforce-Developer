trigger AccountTrigger on Account (before insert) {

    for(Account ac : Trigger.new) {

        if(ac.Rating == null) {

            ac.Rating = 'Hot';

        }
    }
}
