`timescale 1ns/1ps
module encoder_tb;
    reg [7:0] in;
    wire [2:0] out;
    wire valid;
    encoder_8to3 uut (.in(in), .out(out), .valid(valid));
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,encoder_tb);
        $display("Input Binary | Output | Valid");
        in = 8'b00000001; #10 $display("%b | %b | %b", in, out, valid);
        in = 8'b00000010; #10 $display("%b | %b | %b", in, out, valid);
        in = 8'b00000100; #10 $display("%b | %b | %b", in, out, valid);
        in = 8'b00001000; #10 $display("%b | %b | %b", in, out, valid);
        in = 8'b10000000; #10 $display("%b | %b | %b", in, out, valid);
        $finish;
    end
endmodule 