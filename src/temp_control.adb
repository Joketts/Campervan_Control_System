pragma SPARK_Mode (On);

package body Temp_Control is

   procedure Set_Camping_Temp (Desired : in Camping_Range) is
   begin
      Current_Temp := Desired;
   end Set_Camping_Temp;

   function Get_Camping_Temp return Camping_Range is
   begin
      return Current_Temp;
   end Get_Camping_Temp;

end Temp_Control;
