// Тестовая плата для модуля D-триггера
`timescale 1ns/1ps

module d_flipflop_test;

    // Объявление сигналов
    reg clk;
    reg rst;
    reg d;
    wire q;
    wire q_bar;

    // Инстанс D-триггера (предполагаем, что модуль называется d_flipflop)
    d_flipflop uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Тактовый сигнал с периодом 10 нс
    end

    // Инициализация теста
    initial begin
        // Инициализация сигналов
        rst = 1;
        d = 0;
        
        // Сброс
        #15;
        rst = 0;
        
        // Тестирование различных значений D
        #10 d = 1;
        #20 d = 0;
        #20 d = 1;
        #20 d = 0;
        
        // Проверка сброса
        #10 rst = 1;
        #10 rst = 0;
        
        // Еще один тест
        #10 d = 1;
        #20 d = 0;
        
        // Завершение симуляции
        #30 $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time: %t | CLK: %b | RST: %b | D: %b | Q: %b | Q_BAR: %b", 
                 $time, clk, rst, d, q, q_bar);
    end

endmodule

// Пример реализации D-триггера для тестирования
module d_flipflop (
    input clk,
    input rst,
    input d,
    output reg q,
    output reg q_bar
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            q <= 0;
            q_bar <= 1;
        end else begin
            q <= d;
            q_bar <= ~d;
        end
    end

endmodule