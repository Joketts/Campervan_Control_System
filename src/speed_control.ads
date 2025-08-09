pragma SPARK_Mode (On);

with Battery_Control;  use Battery_Control;

package Speed_Control is
   -- raw speed (0..300)
   subtype Speed is Integer range 0 .. 300;

   -- your current roads legal maximum
   Speed_Limit : constant Speed := 100;

   -- this type can only hold speeds up to Speed_Limit
   subtype Driving_Speed is Speed range 0 .. Speed_Limit;

   -- Global state
   Current_Speed : Driving_Speed := 0;

   -- accept only Driving_Speed so no Pre is needed
     procedure Set_Speed (Desired : in Driving_Speed)
     with
       Global => (In_Out => (Current_Speed,
                             Driving_Battery_Level)),
       Pre    => Driving_Battery_OK,
       Post   =>
         (Current_Speed = Desired)
         and then
         (Driving_Battery_Level =
            Driving_Battery_Level'Old - 1);


   -- returns Driving_Speed so its result is by type always less than or equal too Speed_Limit
   function Get_Speed return Driving_Speed
     with
        Post => Get_Speed'Result = Current_Speed;

end Speed_Control;
