pragma SPARK_Mode (On);
package Window_Control is

   type Window_State is record
      Front_Left, Front_Right, Rear_Left, Rear_Right : Boolean;
   end record;

   function All_Windows_Closed (W : Window_State) return Boolean
     with Post => All_Windows_Closed'Result =
       (not W.Front_Left and not W.Front_Right and
          not W.Rear_Left  and not W.Rear_Right);

end Window_Control;
