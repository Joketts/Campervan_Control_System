pragma SPARK_Mode (On);
with Battery_Control; use Battery_Control;
with Temp_Control;    use Temp_Control;
with Window_Control;  use Window_Control;
with Heating_Control; use Heating_Control;

package Camping_Mode is

   procedure Enter_Camping_Mode
     (Desired_Temp  : in Camping_Range;
      Windows       : in Window_State)
   with
       Pre  => Fridge_Allowed
          and Oven_Allowed
          and All_Windows_Closed (Windows),
     Post => Get_Camping_Temp = Desired_Temp;

end Camping_Mode;
