`timescale 1ns/1ps
module tb_seq;
    reg clk, areset, in;
    wire out_mealy;
    

    wire out_uni;
    integer errors = 0, checks = 0, i, matches = 0;

    seqmealy dut1(.clk(clk), .areset(areset), .in(in), .out(out_mealy));
    seq_universal dut2(.clk(clk), .areset(areset), .in(in),
                   .pattern(4'b1011), .out(out_uni));

    initial clk = 0;
    always #5 clk = ~clk;

    
    task do_reset;
        begin
            @(negedge clk);
            areset = 1; in = 0;
            @(negedge clk);
            areset = 0;
        end
    endtask

    
    task send(input b, input expected);
        begin
            @(negedge clk);
            in = b;
            #1 checks = checks + 1;
            if (out_mealy !== expected) begin
                errors = errors + 1;
                $display("FAIL t=%0t in=%b out=%b expected=%b",
                         $time, in, out_mealy, expected);
            end
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_seq);

        // 1011011: two overlapping matches
        do_reset;
        send(1,0); send(0,0); send(1,0); send(1,1);
        send(0,0); send(1,0); send(1,1);

        // 11011: extra 1 at the start (S1 stays in S1)
        do_reset;
        send(1,0); send(1,0); send(0,0); send(1,0);
        send(1,1); 

        // 101011: S3 gets a 0 (goes back to S2)
        do_reset;
        send(1,0); send(0,0); send(1,0); send(0,0);
        send(1,0); send(1,1); 

        do_reset;
        for (i = 0; i < 10000; i = i + 1) begin
             @(negedge clk);
            in = $random;
            #1 checks = checks + 1;
            if (out_mealy) matches = matches + 1;
            if ( out_mealy !== out_uni ) begin
                errors = errors + 1;
                $display("MISMATCH t=%0t mealy=%b uni=%b", $time, out_mealy, out_uni);
    end
end
$display("Random: %0d matches found", matches);

        $display("Done: %0d errors out of %0d checks", errors, checks);
        #10 $finish;
    end
endmodule