pragma SPARK_Mode (On);
with Window_Control; use Window_Control;

package Heating_Control is

   -- only allow heating when windows are all closed
   procedure Enable_Heating (W : in Window_State)
     with Pre  => All_Windows_Closed (W),
     	Post => All_Windows_Closed (W);

end Heating_Control;
