pragma SPARK_Mode (On);

with Seat_Control;    use Seat_Control;
with Speed_Control;   use Speed_Control;
with Battery_Control; use Battery_Control;
with Temp_Control;    use Temp_Control;
with Window_Control; use Window_Control;

package Campervan_Controller is

   type Mode_Type is (Drive, Camp);

   procedure Set_Mode
     (M            : in Mode_Type;
      Seats        : in Seats_State;
      Spd          : in Driving_Speed;
      Desired_Temp : in Camping_Range;
      Windows      : in Window_State)
   with
     Pre =>
         (if M = Drive then
            All_Seats_Correct(Seats) and Spd <= Speed_Limit
           else
            Desired_Temp in Camping_Range
            and All_Windows_Closed(Windows)
            and Fridge_Allowed
            and Oven_Allowed),
     Post =>
         (if M = Camp then
              Get_Camping_Temp = Desired_Temp);

end Campervan_Controller;
