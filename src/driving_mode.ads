pragma SPARK_Mode (On);

with Seat_Control;   use Seat_Control;
with Speed_Control;  use Speed_Control;

package Driving_Mode is

   procedure Enable_Driving
     (Seats        : in Seats_State;
      Current_Speed: in Driving_Speed)
   with
     Pre  => All_Seats_Correct(Seats) and Current_Speed <= Speed_Limit,
     Post => True;

end Driving_Mode;
