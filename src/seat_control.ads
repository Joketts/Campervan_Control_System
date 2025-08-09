pragma SPARK_Mode (On);

package Seat_Control is

   type Seats_State is record
      Front_Left  : Boolean;
      Front_Right : Boolean;
      Rear_Left   : Boolean;
      Rear_Right  : Boolean;
      Center      : Boolean;
   end record;

   function All_Seats_Correct (S : Seats_State) return Boolean
     with
       Post => All_Seats_Correct'Result =
               (S.Front_Left  and S.Front_Right and
                S.Rear_Left   and S.Rear_Right  and
                S.Center);

end Seat_Control;
