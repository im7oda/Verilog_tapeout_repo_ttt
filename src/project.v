/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_alu_3bit (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);


    wire [2:0] A;
    wire [2:0] B;
    wire [1:0] opcode;
    reg [3:0] alu_output;

    assign A = ui_in[2:0];
    assign B = ui_in[5:3];
    assign opcode = ui_in[7:6];

    always @(*) begin
        case(opcode)
            2'b00: alu_output = A + B;
            2'b01: alu_output = A - B;
            2'b10: alu_output = A | B;
            2'b11: alu_output = A & B;
            default: alu_output = 4'b0000;
        endcase
    end
    
    
  // All output pins must be assigned. If not used, assign to 0.
    
    assign uo_out[3:0]  = alu_output;  // Example: ou_out is the sum of ui_in and uio_in

    assign uo_out[7:4] = 4'b0000;
    assign uio_out = 8'b0000_0000;
    assign uio_oe  = 8'b0000_0000;

  // List all unused inputs to prevent warnings
    wire _unused = &{ena, clk, rst_n, uio_in, 1'b0};

endmodule
