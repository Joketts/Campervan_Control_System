pragma SPARK_Mode (On);

with Driving_Mode;    use Driving_Mode;
with Camping_Mode;    use Camping_Mode;

package body Campervan_Controller is

   procedure Set_Mode
     (M            : in Mode_Type;
      Seats        : in Seats_State;
      Spd          : in Driving_Speed;
      Desired_Temp : in Camping_Range;
      Windows      : in Window_State)
   is
   begin
      if M = Drive then
         Enable_Driving (Seats         => Seats,
                         Current_Speed => Spd);
      else
         Enter_Camping_Mode
           (Desired_Temp  => Desired_Temp,
            Windows       => Windows);
      end if;
   end Set_Mode;

end Campervan_Controller;
