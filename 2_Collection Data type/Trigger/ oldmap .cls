A company wants to prevent users from changing an Opportunity's Stage from Closed Won to any other stage.

Once an Opportunity is Closed Won, its Stage must remain Closed Won.

trigger oppstage on Opportunity (before update) {

    oppstagehandler.beforeupdate(Trigger.new, Trigger.oldMap);

}

public class oppstagehandler {

    public static void beforeupdate(List<Opportunity> newlst, Map<Id, Opportunity> oldmp)
     {

        for(Opportunity newOpp : newlst) {

            Opportunity oldOpp = oldmp.get(newOpp.Id);
           
            if(oldOpp.StageName == 'Closed Won'
               && newOpp.StageName != 'Closed Won') {

                newOpp.addError(
                    'You cannot change the Stage of a Closed Won Opportunity.'
                );
            }
        }
    }
}
