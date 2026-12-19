`timescale 1ns/1ps
module tb_piso;
    reg clk = 0;
    reg load_n, serial_in;
    reg [7:0] parallel_in, next_byte;
    wire qh, qh_n;
    integer word_index, bit_index;
    piso_8bit dut(clk, load_n, serial_in, parallel_in, qh, qh_n);
    always #5 clk = ~clk;

    task check_edge(input expected);
        begin
            @(posedge clk);
            #1;
            if ({qh, qh_n} !== {expected, ~expected})
                $fatal(1, "Input=%h time=%t expected=%b got=%b/%b",
                       parallel_in, $time, expected, qh, qh_n);
        end
    endtask

    initial begin
        for (word_index = 0; word_index < 256; word_index = word_index + 1) begin
            parallel_in = word_index;
            next_byte = ~parallel_in;
            load_n = 0;
            serial_in = 0;
            check_edge(parallel_in[7]);
            load_n = 1;
            for (bit_index = 7; bit_index >= 0; bit_index = bit_index - 1) begin
                serial_in = next_byte[bit_index];
                check_edge(parallel_in[bit_index]);
            end
            serial_in = 0;
            for (bit_index = 7; bit_index >= 0; bit_index = bit_index - 1)
                check_edge(next_byte[bit_index]);
        end
        $display("PASS PISO 256 bytes, 4352 clock edges");
        $finish;
    end
endmodule
