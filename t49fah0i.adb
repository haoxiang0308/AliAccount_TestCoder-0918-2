with Ada.Text_IO; use Ada.Text_IO;

procedure t49fah0i is
   task Task1;
   task Task2;
   
   task body Task1 is
   begin
      for I in 1..5 loop
         Put_Line("Task 1: Message " & Integer'Image(I));
         delay 0.5;
      end loop;
   end Task1;
   
   task body Task2 is
   begin
      for I in 1..5 loop
         Put_Line("Task 2: Message " & Integer'Image(I));
         delay 0.7;
      end loop;
   end Task2;

begin
   Put_Line("Main program started");
   delay 3.0; -- Allow tasks to complete
   Put_Line("Main program ending");
end t49fah0i;