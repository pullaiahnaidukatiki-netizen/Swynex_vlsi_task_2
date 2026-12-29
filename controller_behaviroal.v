module digital_controller (

input wire reset,

input wire enable,

input wire input_a,

input wire input_b,

output reg out

);


always @(*) begin

if (reset === 1'b1) begin

out = 1'b0;

end else if (reset === 1'bx) begin

out = 1'bx;

end else begin

out = enable & input_a & input_b;

end

end

endmodule