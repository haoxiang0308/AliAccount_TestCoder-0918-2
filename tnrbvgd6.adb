-- Ada program demonstrating parallel tasks printing messages
with Ada.Text_IO; use Ada.Text_IO;

procedure tnrbvgd6 is
   task type Printer_Task;
   
   task body Printer_Task is
      Task_Name : String := "TASK";
   begin
      for I in 1..3 loop
         Put_Line("Parallel Task - Message " & Integer'Image(I));
         delay 0.2; -- Small delay to allow other tasks to run
      end loop;
   end Printer_Task;

   -- Create multiple tasks
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   Put_Line("All tasks completed.");
end tnrbvgd6;