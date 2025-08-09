pragma SPARK_Mode (On);

package Battery_Control is

   --  Battery state as a percentage
   subtype Battery_Level is Integer range 0 .. 100;

   --  Thresholds
   Min_Fridge_Charge : constant Battery_Level := 30;
   Min_Oven_Charge   : constant Battery_Level := 50;
   Min_Driving_Charge : constant Battery_Level := 20;

   Leisure_Battery_Level : Battery_Level := 100;
   Driving_Battery_Level : Battery_Level := 100;

   function Fridge_Allowed return Boolean
     with
       Post => Fridge_Allowed'Result =
                 (Leisure_Battery_Level >= Min_Fridge_Charge);

   function Oven_Allowed return Boolean
     with
       Post => Oven_Allowed'Result =
         (Leisure_Battery_Level >= Min_Oven_Charge);

   function Driving_Battery_OK return Boolean
     with
       Post => Driving_Battery_OK'Result =
                 (Driving_Battery_Level >= Min_Driving_Charge);
   procedure Use_Fridge
     with
       Pre  => Fridge_Allowed,
       Post => Leisure_Battery_Level =
                 Leisure_Battery_Level'Old - 5;
   procedure Use_Oven
     with
       Pre  => Oven_Allowed,
       Post => Leisure_Battery_Level =
         Leisure_Battery_Level'Old - 10;
    procedure Use_Driving_Energy (Amount : in Battery_Level)
     with
       Global => (In_Out => Driving_Battery_Level),
       Pre    => Driving_Battery_OK
                 and then Amount <= Driving_Battery_Level,
       Post   => Driving_Battery_Level =
                  Driving_Battery_Level'Old - Amount;

end Battery_Control;
