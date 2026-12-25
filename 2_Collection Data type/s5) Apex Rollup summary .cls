//Livescore- run scored calculation adn update in parent match object total run field - so if new insert calculate , if update , delete or undelete calculate again
//in delete for last child delete , we used to fallback 0 , so that if child exist , it will override the total run if not it will show as 0
//Its rollup summary in apex
public class LiveScoreTriggerHandler{
//--------------------------------------- afterInsert-------------------------------------------------------
      public static void afterInsert(List<Live_Score__c>lst){
         Set<Id>st = new Set<ID>();
         for(Live_Score__c li : lst){
             if(li.Match__c != NULL){
                st.add(li.Match__c);
             }
         }
         if(!st.isEmpty()){
         //We cannot use List<live score> becasue sum used here it will give aggregateresult
         //totalRun is alias of sum value
           List<AggregateResult>mlst =[
              SELECT Match__c, SUM(Run_Scored__c) totalScored
              FROM Live_Score__c
              WHERE Match__c IN :st
              GROUP BY Match__c
           ];
           List<Match__c>newlst = new List<Match__c>();
           
          //new concept aggregate result writing pattern
          for(AggregateResult ar: mlst){
              Match__c mc = new Match__c(Id = (Id)ar.get('Match__c'),Total_Runs__c =(Decimal)ar.get('totalScored') );
              newlst.add(mc);
             
          }
          if(!newlst.isEmpty()){
             update newlst;
          }
         
         }
      }
//---------------------------- after update --------------------------------------------------------------------------     
      public static void afterUpdate(List<Live_Score__c>lst, Map<Id,Live_Score__c>oldmp){
         Set<Id>st = new Set<ID>();
         for(Live_Score__c li : lst){
            Live_Score__c oldmap = oldmp.get(li.Id);
          
          //if same run scored for different match or for same match diffrent run scored condn satisfy
            if(li.Match__c != oldmap.Match__c || li.Run_Scored__c != oldmap.Run_Scored__c){
            
                if(li.Match__c != NULL){
                   st.add(li.Match__c);
                }
                //keep both match old and new id in set, so that we can caluclate if move run score from match A to B theit will recalucalate in both match
                if(oldmap.Match__c != NULL){
                   st.add(li.Match__c);
                }
             }
             }
          if(!st.isEmpty()){
             List<AggregateResult> mlst =[
              SELECT Match__c, SUM(Run_Scored__c) totalScored
              FROM Live_Score__c
              WHERE Match__c IN :st
              GROUP BY Match__c
              ];
          
            List<Match__c> newList= new List<Match__c>();
            for(AggregateResult ar : mlst){
            Match__c mc = new Match__c(Id= (Id)ar.get('Match__c'), Total_Runs__c =(Decimal)ar.get('totalScored') );
            newList.add(mc);
            }
          if(!newList.isEmpty()){
             update newList;
          }
          }
         }
         
//-------------------------- after delete-  Runs when a Live Score is deleted (uses Trigger.old) --------------------------------------

        public static void afterDelete(List<Live_Score__c>oldlst){
        Set<Id>st = new Set<ID>();
         for(Live_Score__c li : oldlst){
             if(li.Match__c != NULL){
                st.add(li.Match__c);
             }
         }
         if(!st.isEmpty()){
           Map<Id, Decimal> mp = new Map <Id, Decimal>();
           for(Id vr : st){
           mp.put(vr,0);  //use 0 to start
           }
           //query to calculate
           List<AggregateResult> mlst =[
              SELECT Match__c, SUM(Run_Scored__c) totalScored
              FROM Live_Score__c
              WHERE Match__c IN :st
              GROUP BY Match__c
              ];
              
           //overwite the 0 if there is last child in mp, just overwrite in mp
           for(AggregateResult ar :mlst){
              Id md = (Id) ar.get('Match__c');
              Decimal total = (Decimal)ar.get('totalScored');
              mp.put(md,total!= NULL? total:0); //overrite 0 if  total exist otherwise keep 0
           }
           List<Match__c> newlist = new List<Match__c>();
           for(Id md: mp.keySet()){
              Match__c mt = new Match__c(Id= md, Total_Runs__c= mp.get(md));//get used to collect map value
              newList.add(mt);
           }
           
           if(!newList.isEmpty()){
              update newList;
           }
         }
        
        }
//-------------------------- Undelete:  Runs when a Live Score is restored from the Recycle Bin --------------------------------------
//same concept as afterinsert
        public static void afterUndelete(List<Live_Score__c>lst){
         Set<Id>st = new Set<ID>();
         for(Live_Score__c li : lst){
             if(li.Match__c != NULL){
                st.add(li.Match__c);
             }
         }
         if(!st.isEmpty()){
         //We cannot use List<live score> becasue sum used here it will give aggregateresult
         //totalRun is alias of sum value
           List<AggregateResult>mlst =[
              SELECT Match__c, SUM(Run_Scored__c) totalScored
              FROM Live_Score__c
              WHERE Match__c IN :st
              GROUP BY Match__c
           ];
           List<Match__c>newlst = new List<Match__c>();
           
          //new concept aggregate result writing pattern
          for(AggregateResult ar: mlst){
              Match__c mc = new Match__c(Id = (Id)ar.get('Match__c'),Total_Runs__c =(Decimal)ar.get('totalScored') );
              newlst.add(mc);
             
          }
          if(!newlst.isEmpty()){
             update newlst;
          }
         }
      }
      

     
}
