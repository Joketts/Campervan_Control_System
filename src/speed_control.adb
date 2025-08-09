pragma SPARK_Mode (On);

with Battery_Control;  use Battery_Control;

package body Speed_Control is

   procedure Set_Speed (Desired : in Driving_Speed) is
   begin
      Current_Speed := Desired;
      Use_Driving_Energy (1);
   end Set_Speed;

   function Get_Speed return Driving_Speed is
   begin
      return Current_Speed;
   end Get_Speed;

end Speed_Control;
