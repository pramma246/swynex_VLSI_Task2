
module digital_controller (
    input clk,
    input reset,
    input enable,
    input input_a,
    input input_b,
    output reg y
);

always @(posedge clk)
begin
    if (reset)
        y <= 1'b0;
    else if (enable)
        y <= input_a & input_b;
end

endmodule
