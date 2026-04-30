/*
* Instituto Tecnológico de Costa Rica
* Prof. Dr.-ing. Pablo Mendoza Ponce
* Rev. 1 28 July 2024
*/`timescale 1ns/1ps

module reg_pp_8b_en_ar(
  input logic         clk_i,
  input logic         rst_n_i,
  input logic [7:0]   d_i,
  input logic         en_i,
  output logic [7:0]  q_o);

  // 8-bit register with parallel load
  // Asynchronous active-low reset clears the register to 0.
  // Behavior:
  //  - if rst_n_i == 0 -> q_o <= 0
  //  - else on rising edge of clk_i:
  //      * if en_i == 1 -> parallel load q_o <= d_i
  //      * else         -> hold q_o
  always_ff @(posedge clk_i or negedge rst_n_i) begin
    if (!rst_n_i)
      q_o <= 8'b0;
    else if (en_i)
      q_o <= d_i;
  end

endmodule