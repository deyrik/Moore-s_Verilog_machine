// Comando para fazer o código rodar
// iverilog -o maquina_moore_tb.vvp maquina_moore_tb.v
// vvp maquina_moore_tb.vvp

module maquina_moore(entrada, clk , reset, saida);
    input wire clk;
    input wire reset;
    input wire [7:0] entrada;
    output reg [3:0] saida;
    reg [3:0] state;
    parameter S0 = 4'b0000,
              S1 = 4'b0001,
              S2 = 4'b0010, 
              S3 = 4'b0011,
              S4 = 4'b0100,
              S5 = 4'b0101,
              S8 = 4'b1000,
              S9 = 4'b1001,
              S10 = 4'b1010;

    parameter C1 = 8'b10100111,
              C2 = 8'b10110000,
              C3 = 8'b10010100,
              C4 = 8'b10100010,
              C5 = 8'b10000110,
              C6 = 8'b10111110,
              C7 = 8'b10011001,
              C8 = 8'b10101101;

    initial begin
        state <= S0;
    end
    always @(posedge clk) begin
        if (entrada[7] == 1) begin
            if (reset == 1) begin
                state <= S0;
            end 
            else begin
                case(state)
                    S0: begin
                        if(entrada == C1)
                            state <= S1;
                        if(entrada == C2)
                            state <= S2;
                        if(entrada == C3)
                            state <= S3;
                        if(entrada == C4)
                            state <= S4;
                        if(entrada == C5)
                            state <= S5;
                    end
                    S1: begin
                        if(entrada == C2)
                            state <= S2;
                        if(entrada == C6)
                            state <= S9;
                        if(entrada == C7 || entrada == C3 || entrada == C4 || entrada == C5)
                            state <= S8;
                    end
                    S2: begin
                        if(entrada == C1)
                            state <= S1;
                        if(entrada == C3)
                            state <= S3;
                        if(entrada == C6)
                            state <= S9;
                        if(entrada == C7 || entrada == C4 || entrada == C5) 
                            state <= S8;
                    end
                    S3: begin
                        if(entrada == C2)
                            state <= S2;
                        if(entrada == C4)
                            state <= S4;
                        if(entrada == C6)
                            state <= S9;
                        if(entrada == C7 || entrada == C1 || entrada == C5)
                            state <= S8;
                    end
                    S4: begin
                        if(entrada == C3)
                            state <= S3;
                        if(entrada == C5)
                            state <= S5;
                        if(entrada == C8)
                            state <= S10;
                        if(entrada == C7 || entrada == C1 || entrada == C2)
                            state <= S8;
                    end
                    S5: begin
                        if(entrada == C4)
                            state <= S4;
                        if(entrada == C8)
                            state <= S10;
                        if(entrada == C7 || entrada == C1 || entrada == C2 || entrada == C3)
                            state <= S8;
                    end
                endcase
            end
        end     
    end

    always @(state) begin
        case (state)
            S0:
                saida = S0;
            S1:
                saida = S1;
            S2:
                saida = S2;
            S3:
                saida <= S3;
            S4:
                saida = S4;
            S5:
                saida = S5;
            S8:
                saida = S8;
            S9:
                saida = S9;
            S10:
                saida = S10;
        endcase
    end
endmodule
