`include "maquina_moore.v"

module maquina_moore_tb();
    reg clk;
    reg reset;
    reg [7:0] entrada;
    wire [3:0] saida;
    maquina_moore maquina_moore_tb (entrada, clk , reset, saida);
    initial begin
        forever begin
            clk = 0;
            #10 clk = ~clk;
        end
    end
    initial begin
        $dumpfile("maquina_moore_tb.vcd");
        $dumpvars(0, maquina_moore_tb);
        $monitor("Entrada =  %b      Saida = %b", entrada, saida);
        #10 entrada = 8'b10000000;
        #10 entrada = 8'b10100111;
        #10 entrada = 8'b10110000;
        #10 entrada = 8'b10010100;
        #10 entrada = 8'b10100010;
        #10 entrada = 8'b10000110;
        #10 entrada = 8'b10111110;
        #10 entrada = 8'b10011001;
        #10 entrada = 8'b10101101;
        #10 reset = 1'b1;
        #10 reset = 1'b0;
        #10 entrada = 8'b10100111;
        #10 entrada = 8'b10110000;
        #10 entrada = 8'b10010100;
        #10 entrada = 8'b10111110;
        #100 $finish;
    end
endmodule
