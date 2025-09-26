// Тестовая плата для D-триггера
`timescale 1ns / 1ps

module d_flip_flop_tb;
    reg clk;
    reg rst_n;
    reg d;
    wire q;

    // Подключение тестируемого модуля (предполагаем, что он называется d_flip_flop)
    d_flip_flop uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q)
    );

    // Генерация тактового сигнала (период 10 нс)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Основной процесс теста
    initial begin
        // Инициализация сигналов
        d = 0;
        rst_n = 0;

        // Сброс
        #10;
        rst_n = 1; // Отпускание сброса
        #10;

        // Тестирование переключения
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;

        // Завершение симуляции
        #20;
        $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t, clk: %b, rst_n: %b, d: %b, q: %b", $time, clk, rst_n, d, q);
    end

endmodule