pragma SPARK_Mode (On);

package body Seat_Control is

   function All_Seats_Correct (S : Seats_State) return Boolean is
   begin
      return S.Front_Left  and S.Front_Right and
             S.Rear_Left   and S.Rear_Right  and
             S.Center;
   end All_Seats_Correct;

end Seat_Control;
