`timescale 1ns/1ps

module ram_16x8 (
    input  wire       clk,
    input  wire       reset,

    input  wire       write_en,
    input  wire       read_en,

    input  wire [3:0] address,
    input  wire [7:0] write_data,

    output reg  [7:0] read_data
);

    // 16 memory locations, each 8 bits wide
    reg [7:0] memory [0:15];

    integer i;

    always @(posedge clk) begin

        if (reset) begin

            read_data <= 8'h00;

            for (i = 0; i < 16; i = i + 1)
                memory[i] <= 8'h00;

        end

        else begin

            // Synchronous write
            if (write_en)
                memory[address] <= write_data;

            // Synchronous read
            if (read_en)
                read_data <= memory[address];

        end

    end

endmodule