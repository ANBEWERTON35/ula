`timescale 1ns/1ps

import ula_pkg::*;

module tb_ula;

    parameter WIDTH = 8;

    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    logic [2:0] op;
    logic [WIDTH-1:0] result;

    // =========================
    // Opcodes locais do TB 
    // incluido o o SHL como nova operação
    // fazendo atualização de 1:0 para 2:00
    // =========================
        // DEFINIÇÕES DO ENUM VEM DO PACKAGE
    // =========================
    // DUT
    // =========================
    ula #(
        .WIDTH(WIDTH)
    ) dut (
        .a(a),
        .b(b),
        .op(op),
        .result(result)
    );

     // =========================
    // DUMP DAS VARIÁVEIS PARA FORMA DE ONDA (NOVO)
    // =========================
    initial begin
        $dumpfile("tb_ula.vcd");     // Nome do arquivo de waveform
        $dumpvars(0, tb_ula);        // Dump de todas as variáveis do módulo tb_ula
    end

    // =========================
    // TESTE COM MÚLTIPLAS OPERAÇÕES E ENTRADAS (MODIFICADO)
    // =========================
    initial begin

        $display("=========================================");
        $display("Inicio da simulacao da ULA");
        $display("=========================================");
        $display("Time\tOp\ta\tb\tresult");
        $display("-----------------------------------------");

        // Teste 1: NOP
        a = 10; b = 5; op = NOP;
        #10;
        $display("%0t\tNOP\t%0d\t%0d\t%0d", $time, a, b, result);

        // Teste 2: ADD
        a = 10; b = 5; op = ADD;
        #10;
        $display("%0t\tADD\t%0d\t%0d\t%0d", $time, a, b, result);

        // Teste 3: SUB
        a = 10; b = 3; op = SUB;
        #10;
        $display("%0t\tSUB\t%0d\t%0d\t%0d", $time, a, b, result);

        // Teste 4: MULT
        a = 4; b = 3; op = MULT;
        #10;
        $display("%0t\tMULT\t%0d\t%0d\t%0d", $time, a, b, result);

        // Teste 5: SHIFT LEFT (NOVA OPERAÇÃO)
        a = 8'b00001111; b = 0; op = SHL;
        #10;
        $display("%0t\tSHL\t%0d\t%0d\t%0d (binario: %b)", $time, a, b, result, result);

        // Teste 6: ADD com valores diferentes
        a = 255; b = 1; op = ADD;
        #10;
        $display("%0t\tADD\t%0d\t%0d\t%0d", $time, a, b, result);

        // Teste 7: SUB resultando negativo
        a = 0; b = 1; op = SUB;
        #10;
        $display("%0t\tSUB\t%0d\t%0d\t%0d", $time, a, b, result);

        // Teste 8: MULT com valores maiores
        a = 15; b = 15; op = MULT;
        #10;
        $display("%0t\tMULT\t%0d\t%0d\t%0d", $time, a, b, result);

        // Teste 9: SHIFT LEFT com outro valor
        a = 8'b10000001; b = 0; op = SHL;
        #10;
        $display("%0t\tSHL\t%0d\t%0d\t%0d (binario: %b)", $time, a, b, result, result);

        // Teste 10: SHIFT LEFT com zero
        a = 0; b = 0; op = SHL;
        #10;
        $display("%0t\tSHL\t%0d\t%0d\t%0d", $time, a, b, result);

        // Teste 11: ADD com valores intermediários
        a = 127; b = 1; op = ADD;
        #10;
        $display("%0t\tADD\t%0d\t%0d\t%0d", $time, a, b, result);

        // Teste 12: MULT com um dos valores zero
        a = 0; b = 5; op = MULT;
        #10;
        $display("%0t\tMULT\t%0d\t%0d\t%0d", $time, a, b, result);

        $display("=========================================");
        $display("Fim da simulacao");
        $display("=========================================");

        #20;
        $finish;

    end

endmodule