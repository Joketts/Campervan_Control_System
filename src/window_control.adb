pragma SPARK_Mode (On);

with Ada.Text_IO; use Ada.Text_IO;

package body Window_Control is

   function All_Windows_Closed (W : Window_State) return Boolean is
   begin
      return not W.Front_Left and not W.Front_Right and
        not W.Rear_Left  and not W.Rear_Right;
   end All_Windows_Closed;

end Window_Control;
