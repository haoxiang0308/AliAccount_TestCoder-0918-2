-- Ada program demonstrating parallel tasks printing messages
with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification; use Ada.Task_Identification;

procedure Parallel_Tasks_Demo is
   task type Printer_Task;
   type Printer_Task_Access is access Printer_Task;

   task body Printer_Task is
      Task_Id : constant Task_Identification.Task_Id := Current_Task;
      Task_Name : constant String := Image(Task_Id);
   begin
      for I in 1..5 loop
         Put_Line("Task " & Task_Name & " - Message " & Integer'Image(I));
         delay 0.1; -- Small delay to allow other tasks to run
      end loop;
   end Printer_Task;

   -- Create multiple tasks
   Task1 : aliased Printer_Task;
   Task2 : aliased Printer_Task;
   Task3 : aliased Printer_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- Wait for all tasks to complete
   null; -- Tasks run to completion automatically in this example
   
   Put_Line("All tasks completed.");
end Parallel_Tasks_Demo;