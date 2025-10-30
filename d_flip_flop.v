// D Flip-Flop with asynchronous reset
module d_flip_flop (
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  // Assign the inverted output
  assign q_bar = ~q;

  // D Flip-Flop logic
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end

endmodule