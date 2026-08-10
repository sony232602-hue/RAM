`timescale 1ns/1ps

module ram_16x8_tb;

    reg        clk;
    reg        reset;
    reg        write_en;
    reg        read_en;

    reg  [3:0] address;
    reg  [7:0] write_data;

    wire [7:0] read_data;

    integer tests;
    integer passed;
    integer failed;

    // ---------------------------------------------------------
    // Instantiate RAM
    // ---------------------------------------------------------

    ram_16x8 uut (
        .clk(clk),
        .reset(reset),
        .write_en(write_en),
        .read_en(read_en),
        .address(address),
        .write_data(write_data),
        .read_data(read_data)
    );


    // ---------------------------------------------------------
    // Clock generation
    // ---------------------------------------------------------

    always #5 clk = ~clk;


    // ---------------------------------------------------------
    // Testbench
    // ---------------------------------------------------------

    initial begin

        clk       = 1'b0;
        reset     = 1'b1;
        write_en  = 1'b0;
        read_en   = 1'b0;
        address   = 4'b0000;
        write_data = 8'h00;

        tests  = 0;
        passed = 0;
        failed = 0;

        $display("");
        $display("================================================");
        $display("          16 x 8 SYNCHRONOUS RAM");
        $display("              SIMULATION START");
        $display("================================================");
        $display("");


        // -----------------------------------------------------
        // TEST 1: RESET
        // -----------------------------------------------------

        @(posedge clk);
        #1;

        tests = tests + 1;

        if (read_data == 8'h00) begin
            $display("TEST 1 PASSED: Reset successful");
            passed = passed + 1;
        end
        else begin
            $display("TEST 1 FAILED: Reset output = %h",
                     read_data);
            failed = failed + 1;
        end

        reset = 1'b0;


        // -----------------------------------------------------
        // TEST 2: WRITE ADDRESS 0
        // -----------------------------------------------------

        address    = 4'd0;
        write_data = 8'hA5;
        write_en   = 1'b1;

        @(posedge clk);
        #1;

        write_en = 1'b0;

        $display(
            "WRITE: Address=%0d Data=%h",
            address,
            write_data
        );


        // -----------------------------------------------------
        // TEST 3: READ ADDRESS 0
        // -----------------------------------------------------

        address = 4'd0;
        read_en = 1'b1;

        @(posedge clk);
        #1;

        tests = tests + 1;

        if (read_data == 8'hA5) begin
            $display(
                "TEST 3 PASSED: Read Address 0 -> Data = %h",
                read_data
            );
            passed = passed + 1;
        end
        else begin
            $display(
                "TEST 3 FAILED: Expected A5, Got %h",
                read_data
            );
            failed = failed + 1;
        }

        read_en = 1'b0;


        // -----------------------------------------------------
        // TEST 4: WRITE ADDRESS 5
        // -----------------------------------------------------

        address    = 4'd5;
        write_data = 8'h3C;
        write_en   = 1'b1;

        @(posedge clk);
        #1;

        write_en = 1'b0;

        $display(
            "WRITE: Address=%0d Data=%h",
            address,
            write_data
        );


        // -----------------------------------------------------
        // TEST 5: READ ADDRESS 5
        // -----------------------------------------------------

        address = 4'd5;
        read_en = 1'b1;

        @(posedge clk);
        #1;

        tests = tests + 1;

        if (read_data == 8'h3C) begin
            $display(
                "TEST 5 PASSED: Read Address 5 -> Data = %h",
                read_data
            );
            passed = passed + 1;
        end
        else begin
            $display(
                "TEST 5 FAILED: Expected 3C, Got %h",
                read_data
            );
            failed = failed + 1;
        }

        read_en = 1'b0;


        // -----------------------------------------------------
        // TEST 6: WRITE MULTIPLE LOCATIONS
        // -----------------------------------------------------

        address    = 4'd1;
        write_data = 8'h11;
        write_en   = 1'b1;

        @(posedge clk);
        #1;

        address    = 4'd2;
        write_data = 8'h22;

        @(posedge clk);
        #1;

        address    = 4'd3;
        write_data = 8'h33;

        @(posedge clk);
        #1;

        write_en = 1'b0;

        $display("WRITE MULTIPLE: Addr 1 = 11");
        $display("WRITE MULTIPLE: Addr 2 = 22");
        $display("WRITE MULTIPLE: Addr 3 = 33");


        // -----------------------------------------------------
        // TEST 7: READ ADDRESS 1
        // -----------------------------------------------------

        address = 4'd1;
        read_en = 1'b1;

        @(posedge clk);
        #1;

        tests = tests + 1;

        if (read_data == 8'h11) begin
            $display(
                "TEST 7 PASSED: Address 1 -> Data = %h",
                read_data
            );
            passed = passed + 1;
        end
        else begin
            $display(
                "TEST 7 FAILED: Expected 11, Got %h",
                read_data
            );
            failed = failed + 1;
        }


        // -----------------------------------------------------
        // TEST 8: READ ADDRESS 2
        // -----------------------------------------------------

        address = 4'd2;

        @(posedge clk);
        #1;

        tests = tests + 1;

        if (read_data == 8'h22) begin
            $display(
                "TEST 8 PASSED: Address 2 -> Data = %h",
                read_data
            );
            passed = passed + 1;
        end
        else begin
            $display(
                "TEST 8 FAILED: Expected 22, Got %h",
                read_data
            );
            failed = failed + 1;
        }


        // -----------------------------------------------------
        // TEST 9: READ ADDRESS 3
        // -----------------------------------------------------

        address = 4'd3;

        @(posedge clk);
        #1;

        tests = tests + 1;

        if (read_data == 8'h33) begin
            $display(
                "TEST 9 PASSED: Address 3 -> Data = %h",
                read_data
            );
            passed = passed + 1;
        end
        else begin
            $display(
                "TEST 9 FAILED: Expected 33, Got %h",
                read_data
            );
            failed = failed + 1;
        }

        read_en = 1'b0;


        // -----------------------------------------------------
        // TEST 10: READ ENABLE DISABLED
        // -----------------------------------------------------

        address = 4'd1;
        read_en = 1'b0;

        @(posedge clk);
        #1;

        tests = tests + 1;

        // Output should remain unchanged
        if (read_data == 8'h33) begin
            $display(
                "TEST 10 PASSED: Read disabled, output held at %h",
                read_data
            );
            passed = passed + 1;
        end
        else begin
            $display(
                "TEST 10 FAILED: Output changed to %h",
                read_data
            );
            failed = failed + 1;
        }


        // -----------------------------------------------------
        // TEST 11: OVERWRITE EXISTING LOCATION
        // -----------------------------------------------------

        address    = 4'd5;
        write_data = 8'hFF;
        write_en   = 1'b1;

        @(posedge clk);
        #1;

        write_en = 1'b0;

        address = 4'd5;
        read_en = 1'b1;

        @(posedge clk);
        #1;

        tests = tests + 1;

        if (read_data == 8'hFF) begin
            $display(
                "TEST 11 PASSED: Address 5 overwritten -> %h",
                read_data
            );
            passed = passed + 1;
        end
        else begin
            $display(
                "TEST 11 FAILED: Expected FF, Got %h",
                read_data
            );
            failed = failed + 1;
        }

        read_en = 1'b0;


        // -----------------------------------------------------
        // FINAL SUMMARY
        // -----------------------------------------------------

        $display("");
        $display("================================================");
        $display("                TEST SUMMARY");
        $display("================================================");

        $display("Total tests : %0d", tests);
        $display("Passed      : %0d", passed);
        $display("Failed      : %0d", failed);

        if (failed == 0)
            $display("RESULT      : ALL TESTS PASSED");
        else
            $display("RESULT      : SOME TESTS FAILED");

        $display("================================================");
        $display("");

        $finish;

    end

endmodule