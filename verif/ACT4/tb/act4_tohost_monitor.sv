// Generic ACT tohost monitor.
//
// IMPORTANT: These ports form a verification-side adapter contract. They are
// NOT mandated RISC-V architectural signals and are NOT connected to the
// current MEDS-S1 RTL. The future DUT adapter must translate the real memory
// interface into the normalized store-event semantics documented below.
module act4_tohost_monitor (
  input  logic        clk_i,
  input  logic        rst_ni,

  // Address of the `tohost` ELF symbol, supplied by the ELF loader/testbench.
  input  logic [63:0] tohost_addr_i,

  // One-cycle event for each successfully completed store, emitted exactly
  // once by the DUT adapter (not a raw AXI WVALID/WREADY handshake).
  input  logic        store_valid_i,

  // Effective byte address of the architectural store. `store_data_i` holds
  // the unshifted store value in its least-significant bits. `store_strb_i`
  // is normalized relative to store_addr_i: bit 0 enables byte at store_addr.
  input  logic [63:0] store_addr_i,
  input  logic [63:0] store_data_i,
  input  logic [7:0]  store_strb_i,

  output logic        done_o,
  output logic        pass_o,
  output logic [31:0] result_o
);

  logic tohost_word_write;

  // MEDS-S1's model macros report completion with a 32-bit SW to the first
  // word of the 64-bit tohost object: 1 = pass, 3 = fail. Ignore the initial
  // zero value and unrelated/partial writes.
  always_comb begin
    tohost_word_write = store_valid_i &&
                        (store_addr_i == tohost_addr_i) &&
                        (store_strb_i[3:0] == 4'hF) &&
                        (store_data_i[31:0] != 32'd0);
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      done_o   <= 1'b0;
      pass_o   <= 1'b0;
      result_o <= 32'b0;
    end else if (!done_o && tohost_word_write) begin
      result_o <= store_data_i[31:0];
      done_o   <= 1'b1;
      pass_o   <= (store_data_i[31:0] == 32'd1);
    end
  end

endmodule
