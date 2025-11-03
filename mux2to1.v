// Módulo Verilog para un multiplexor 2:1
module mux2to1(
    input wire I0,    // Entrada 0
    input wire I1,    // Entrada 1
    input wire S,     // Línea de selección
    output wire Y     // Salida
);

    // Asignación de la salida basada en la línea de selección
    assign Y = S ? I1 : I0;

endmodule