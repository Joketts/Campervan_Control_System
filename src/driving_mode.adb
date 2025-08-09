pragma SPARK_Mode (On);
with Ada.Text_IO; use Ada.Text_IO;


package body Driving_Mode is

   procedure Enable_Driving
     (Seats        : in Seats_State;
      Current_Speed: in Driving_Speed)
   is
   begin
      -- Simulate seat sensor check
      if All_Seats_Correct (Seats) then
         Put_Line ("[Driving_Mode] Seats ok.");
      else
         Put_Line ("[Driving_Mode] ERROR: seats not correctly stowed!");
         return;
      end if;

      -- Simulate speed check
      if Current_Speed <= Speed_Limit then
         Put_Line ("[Driving_Mode] Speed (" &
                   Driving_Speed'Image (Current_Speed) &
                   ") within limit (" &
                   Driving_Speed'Image (Speed_Limit) & ").");
      end if;

      -- Activate driving actuators
      Put_Line ("[Driving_Mode] Driving mode engaged.");
   end Enable_Driving;

end Driving_Mode;
