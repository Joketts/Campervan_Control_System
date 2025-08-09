pragma SPARK_Mode (On);

with Ada.Text_IO;      use Ada.Text_IO;
with Battery_Control;  use Battery_Control;
with Temp_Control;     use Temp_Control;
with Window_Control;   use Window_Control;
with Heating_Control;  use Heating_Control;

package body Camping_Mode is

   procedure Enter_Camping_Mode
     (Desired_Temp  : in Camping_Range;
      Windows       : in Window_State)
   is
   begin
      Put_Line ("[Camping_Mode] Entering camping mode...");

      Set_Camping_Temp (Desired_Temp);
      Put_Line ("[Camping_Mode] Temperature set to " &
                Camping_Range'Image (Get_Camping_Temp));

      if Fridge_Allowed then
         Use_Fridge;
      else
         Put_Line ("[Camping_Mode] WARNING: insufficient battery for fridge.");
      end if;

      if Oven_Allowed then
         Use_Oven;
      else
         Put_Line ("[Camping_Mode] WARNING: insufficient battery for oven.");
      end if;

      Enable_Heating (Windows);

      Put_Line ("[Camping_Mode] Camping mode ready.");
   end Enter_Camping_Mode;

end Camping_Mode;
