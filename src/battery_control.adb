pragma SPARK_Mode (On);

package body Battery_Control is


   function Fridge_Allowed return Boolean is
   begin
      return Leisure_Battery_Level >= Min_Fridge_Charge;
   end Fridge_Allowed;

   function Oven_Allowed return Boolean is
   begin
      return Leisure_Battery_Level >= Min_Oven_Charge;
   end Oven_Allowed;

   procedure Use_Fridge is
   begin
      Leisure_Battery_Level := Leisure_Battery_Level - 5;
   end Use_Fridge;

   procedure Use_Oven is
   begin
      Leisure_Battery_Level := Leisure_Battery_Level - 10;
   end Use_Oven;

   function Driving_Battery_OK return Boolean is
   begin
      return Driving_Battery_Level >= Min_Driving_Charge;
   end Driving_Battery_OK;

   procedure Use_Driving_Energy (Amount : in Battery_Level) is
   begin
      Driving_Battery_Level := Driving_Battery_Level - Amount;
   end Use_Driving_Energy;

end Battery_Control;

