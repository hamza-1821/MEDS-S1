// Generic cycle watchdog for an ACT DUT simulation.
//
// This module is testbench infrastructure, not part of the RISC-V ISA and not
// connected to a specific MEDS-S1 core interface. The eventual testbench
// supplies the clock/reset and the completion signal from the tohost monitor.
module act4_cycle_watchdog #(
  parameter longint unsigned MAX_CYCLES = 10_000_000
) (
  input  logic        clk_i,
  input  logic        rst_ni,
  input  logic        done_i,
  output logic        timeout_o,
  output logic [63:0] cycles_o
);

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      cycles_o  <= 64'd0;
      timeout_o <= 1'b0;
    end else if (!done_i && !timeout_o) begin
      cycles_o <= cycles_o + 64'd1;
      if (cycles_o + 64'd1 >= MAX_CYCLES)
        timeout_o <= 1'b1;
    end
  end

endmodule
