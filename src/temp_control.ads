pragma SPARK_Mode (On);

package Temp_Control is

   -- full thermometer
   type Temperature is new Integer range -50 .. 100;

   -- only valid camping temperatures
   subtype Camping_Range is Temperature range 10 .. 19;

   Current_Temp : Camping_Range := 15;

   -- takes a Camping_Range always safe
   procedure Set_Camping_Temp (Desired : in Camping_Range)
     with
       Post => Get_Camping_Temp = Desired;

   -- returns a Camping_Range always within 10..19
   function Get_Camping_Temp return Camping_Range
     with Post => Get_Camping_Temp'Result in Current_Temp;
end Temp_Control;
