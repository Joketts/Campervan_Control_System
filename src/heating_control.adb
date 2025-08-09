pragma SPARK_Mode (On);
with Ada.Text_IO;       use Ada.Text_IO;
with Window_Control;    use Window_Control;

package body Heating_Control is

   procedure Enable_Heating (W : in Window_State) is
   begin
      Put_Line ("[Heating_Control] Heater enabled (windows closed).");
   end Enable_Heating;

end Heating_Control;
