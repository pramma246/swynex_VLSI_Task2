
module task02_testbench;

reg clk;
reg reset;
reg enable;
reg input_a;
reg input_b;

wire y;

integer i;
integer pass_count;
integer fail_count;

reg expected_output;

digital_controller uut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .y(y)
);

initial begin
    clk = 0;
end

always #5 clk = ~clk;

initial begin

    pass_count = 0;
    fail_count = 0;

    reset = 1;
    enable = 0;
    input_a = 0;
    input_b = 0;

    $display("TASK 02 VERIFICATION STARTED");

    // Initialize output using synchronous reset
    @(posedge clk);
    #1;

    // Start test cases
    for (i = 1; i <= 16; i = i + 1) begin

        @(negedge clk);

        reset = (i >= 9);

        enable = ((i >= 5 && i <= 8) ||
                  (i >= 13 && i <= 16));

        input_a = ((i == 3) || (i == 4) ||
                   (i == 7) || (i == 8) ||
                   (i == 11) || (i == 12) ||
                   (i == 15) || (i == 16));

        input_b = ((i == 2) || (i == 4) ||
                   (i == 6) || (i == 8) ||
                   (i == 10) || (i == 12) ||
                   (i == 14) || (i == 16));

        // Expected output follows DUT behavior
        if (reset)
            expected_output = 0;
        else if (enable)
            expected_output = input_a & input_b;
        else
            expected_output = y;

        @(posedge clk);
        #1;

        $display("T%02d Expected=%b Actual=%b",
                 i, expected_output, y);

        if (y === expected_output) begin
            $display("PASS");
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL");
            fail_count = fail_count + 1;
        end
    end

    $display("-------------------------");
    $display("TOTAL PASS = %0d", pass_count);
    $display("TOTAL FAIL = %0d", fail_count);
    $display("-------------------------");

    $finish;

end

endmodule
