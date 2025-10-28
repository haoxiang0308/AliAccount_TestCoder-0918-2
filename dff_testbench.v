// Тестовая плата для D-триггера
module dff_testbench;
    reg clk;
    reg rst;
    reg d;
    wire q;
    
    // Инстанс D-триггера (предполагается, что модуль dff уже существует)
    dff uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );
    
    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10
    end
    
    // Тестирование
    initial begin
        // Инициализация
        rst = 1;
        d = 0;
        #10;
        
        // Сброс
        rst = 0;
        #10;
        
        // Тестовые векторы
        d = 1; #10;
        d = 0; #10;
        d = 1; #10;
        d = 1; #10;
        d = 0; #10;
        
        // Повтор с асинхронным сбросом
        rst = 1; #10;
        rst = 0; d = 1; #10;
        d = 0; #10;
        
        // Завершение симуляции
        #20;
        $finish;
    end
    
    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t | CLK: %b | RST: %b | D: %b | Q: %b", $time, clk, rst, d, q);
    end
endmodule