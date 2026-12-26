module counter_tb;

reg clk;
reg reset;
wire [3:0] count;

counter uut (
    .clk(clk),
    .reset(reset),
    .count(count)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    reset = 1;
    #10;
    reset = 0;

    #80;
    reset = 1;
    #10;
    reset = 0;
end

initial begin
    $dumpfile("counter.vcd");
    $dumpvars(0, counter_tb);

    #6;

    if(count!== 4'b0000)
        $display("Test failed: count is not reset to 0");
    else
        $display("Test passed: count is reset to 0");

    #10;
    if (count !== 4'b0001)
        $display("FAIL: Count should be 0001");
    else
        $display("PASS: Count is 0001");

    #10;
    if (count !== 4'b0010)
        $display("FAIL: Count should be 0010");
    else
        $display("PASS: Count is 0010");

    #10;
    if (count !== 4'b0011)
        $display("FAIL: Count should be 0011");
    else
        $display("PASS: Count is 0011");

    #10;
    if (count !== 4'b0100)
        $display("FAIL: Count should be 0100");
    else
        $display("PASS: Count is 0100");

    #154;
    $finish;
end

endmodule