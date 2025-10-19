with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Print is
   package TIO renames Ada.Text_IO;
   
   -- 定义一个任务类型，用于并行打印消息
   task type Printer_Task is
      entry Start(Id: in Integer);
   end Printer_Task;

   -- 任务的具体实现
   task body Printer_Task is
      My_Id : Integer;
      subtype Message_Range is Integer range 1..5;
      package Rand is new Ada.Numerics.Discrete_Random(Message_Range);
      Gen : Rand.Generator;
      Wait_Time : Integer;
   begin
      accept Start(Id: in Integer) do
         My_Id := Id;
      end Start;
      
      -- 初始化随机数生成器
      Rand.Reset(Gen);
      
      for I in 1..3 loop
         -- 生成随机等待时间，以产生交错输出效果
         Wait_Time := Rand.Random(Gen);
         delay Duration(Wait_Time) / 10.0;  -- 延迟0.1到0.5秒
         
         TIO.Put("Task ");
         TIO.Put(My_Id'Img);
         TIO.Put(" - Message ");
         TIO.Put(I'Img);
         TIO.Put_Line(" - Printing from parallel task");
      end loop;
   end Printer_Task;
   
   -- 创建一些任务实例
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   TIO.Put_Line("Starting parallel printing tasks...");
   
   -- 启动任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);
   
   TIO.Put_Line("All tasks started. Waiting for completion...");
   
   -- 等待任务完成（实际上任务会自动结束）
   delay 2.0;
   
   TIO.Put_Line("Program completed.");
end Parallel_Print;