with Ada.Text_IO;            use Ada.Text_IO;
with Campervan_Controller;   use Campervan_Controller;
with Seat_Control;           use Seat_Control;
with Speed_Control;          use Speed_Control;
with Battery_Control;        use Battery_Control;
with Temp_Control;           use Temp_Control;
with Window_Control; use Window_Control;

procedure Main is
   -- Prepare test data
   All_Seats : Seats_State := (
      Front_Left  => True,  Front_Right => True,
      Rear_Left   => True,  Rear_Right  => True,
      Center      => True
   );
   Test_Spd   : Driving_Speed := Speed_Limit - 10;
   Desired_T  : Camping_Range := 12;
   All_Windows    : Window_State := (
      Front_Left  => False,
      Front_Right => False,
      Rear_Left   => False,
      Rear_Right  => False);
begin


   -- 1. Engage driving mode
   Put_Line ("-> Setting mode to Drive");
   Set_Mode (M            => Drive,
             Seats        => All_Seats,
             Spd          => Test_Spd,
             Desired_Temp => Desired_T,
             Windows      => All_Windows);

   -- 2. Simulate arrival and switch to camping
   Put_Line ("-> Now switching to Camp");
   Set_Mode (M            => Camp,
             Seats        => All_Seats,
             Spd          => 0,
             Desired_Temp => Desired_T,
             Windows      => All_Windows);

   Put_Line ("=== End of Simulation ===");
end Main;
