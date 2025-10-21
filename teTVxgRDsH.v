`timescale 1ns / 1ps

module d_flip_flop_testbench;
    
    // Объявление сигналов
    reg clk;
    reg reset;
    reg d;
    wire q;
    
    // Подключение тестируемого модуля (предполагается, что он называется d_flip_flop)
    d_flip_flop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );
    
    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Тактовый сигнал с периодом 10 (5+5)
    end
    
    // Тестирование
    initial begin
        // Инициализация сигналов
        reset = 1;
        d = 0;
        
        // Сброс
        #10;
        reset = 0;
        
        // Тест 1: D = 0
        #10;
        d = 0;
        #10;
        
        // Тест 2: D = 1
        d = 1;
        #10;
        
        // Тест 3: D = 0
        d = 0;
        #10;
        
        // Тест 4: D = 1
        d = 1;
        #20; // Дополнительное время для наблюдения
        
        $finish;
    end
    
    // Мониторинг сигналов
    initial begin
        $monitor("Time: %t, CLK: %b, RESET: %b, D: %b, Q: %b", $time, clk, reset, d, q);
    end
    
endmodule