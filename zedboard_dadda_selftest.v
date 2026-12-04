`timescale 1ns/100ps

// ================================================================
// ZEDBOARD HARDWARE SELF-TEST FOR DADDA_16X16_MULTIPLIER
// ================================================================
//
// On power-up (and whenever you press BTNC or BTNU) the board feeds
// the Dadda multiplier with test vectors and compares every product
// against the FPGA's built-in signed multiplier (a * b).
//
// Test vectors:
//   1) 144 corner cases  : every pair from 12 special values
//                          (0, 1, -1, 2, 32767, 32766, -32768,
//                           -32767, 0x5555, 0xAAAA, 0x00FF, 0xFF00)
//   2) 2^26 random pairs : xorshift32 generator, one pair per clock
//
// LEDs:
//   LD0 = RUNNING        (on while tests are being applied)
//   LD1 = PASS           (on when ALL tests finished with no mismatch)
//   LD2 = FAIL           (sticky - any single mismatch)
//   LD3 = corner tests finished, random tests started
//   LD7..LD4 = progress of the random phase
//
// SW0 = fault injection: with SW0 UP the Dadda output is deliberately
//       corrupted, so LD2 (FAIL) MUST light. This proves the test can
//       actually detect errors. Press BTNC after changing SW0.
//
// Uses the same port names as zedboard_mac_top, so the existing
// zedboard_mac.xdc works unchanged.
// ================================================================

module zedboard_dadda_selftest (
    input  wire       clk,
    input  wire       btn_reset,
    input  wire       btn_start,
    input  wire [7:0] sw,
    output wire [7:0] led
);

    localparam RAND_BITS = 26;      // 2^26 random tests, ~0.7 s at 100 MHz


    // ============================================================
    // Restart (BTNC or BTNU), synchronized
    // ============================================================

    reg r0 = 1'b0;
    reg r1 = 1'b0;
    reg s0 = 1'b0;
    reg s1 = 1'b0;

    always @(posedge clk) begin
        r0 <= btn_reset;
        r1 <= r0;
        s0 <= btn_start;
        s1 <= s0;
    end

    wire restart = r1 | s1;


    // ============================================================
    // Fault-injection switch (SW0), synchronized
    // ============================================================

    reg i0 = 1'b0;
    reg i1 = 1'b0;

    always @(posedge clk) begin
        i0 <= sw[0];
        i1 <= i0;
    end


    // ============================================================
    // Corner values
    // ============================================================

    function [15:0] corner_val;
        input [3:0] k;
        begin
            case (k)
                4'd0:    corner_val = 16'h0000;   //      0
                4'd1:    corner_val = 16'h0001;   //      1
                4'd2:    corner_val = 16'hFFFF;   //     -1
                4'd3:    corner_val = 16'h0002;   //      2
                4'd4:    corner_val = 16'h7FFF;   //  32767
                4'd5:    corner_val = 16'h7FFE;   //  32766
                4'd6:    corner_val = 16'h8000;   // -32768
                4'd7:    corner_val = 16'h8001;   // -32767
                4'd8:    corner_val = 16'h5555;
                4'd9:    corner_val = 16'hAAAA;
                4'd10:   corner_val = 16'h00FF;
                default: corner_val = 16'hFF00;
            endcase
        end
    endfunction


    // ============================================================
    // xorshift32 pseudo-random generator (period 2^32 - 1)
    // ============================================================

    function [31:0] xorshift;
        input [31:0] s;
        reg   [31:0] t;
        begin
            t        = s ^ (s << 13);
            t        = t ^ (t >> 17);
            xorshift = t ^ (t << 5);
        end
    endfunction


    // ============================================================
    // Test-vector generator
    // phase 0 = corner cases, 1 = random, 2 = finished
    // ============================================================

    reg [3:0]           ci      = 4'd0;
    reg [3:0]           cj      = 4'd0;
    reg [31:0]          x       = 32'h1ACEB00C;
    reg [RAND_BITS-1:0] cnt     = {RAND_BITS{1'b0}};
    reg [1:0]           phase   = 2'd0;
    reg [15:0]          a_q     = 16'd0;
    reg [15:0]          b_q     = 16'd0;
    reg                 valid_q = 1'b0;

    always @(posedge clk) begin

        if (restart) begin

            ci      <= 4'd0;
            cj      <= 4'd0;
            x       <= 32'h1ACEB00C;
            cnt     <= {RAND_BITS{1'b0}};
            phase   <= 2'd0;
            valid_q <= 1'b0;

        end

        else begin

            case (phase)

                2'd0: begin

                    a_q     <= corner_val(ci);
                    b_q     <= corner_val(cj);
                    valid_q <= 1'b1;

                    if (cj == 4'd11) begin
                        cj <= 4'd0;
                        if (ci == 4'd11)
                            phase <= 2'd1;
                        else
                            ci <= ci + 4'd1;
                    end
                    else begin
                        cj <= cj + 4'd1;
                    end

                end

                2'd1: begin

                    a_q     <= x[15:0];
                    b_q     <= x[31:16];
                    valid_q <= 1'b1;

                    x       <= xorshift(x);
                    cnt     <= cnt + 1'b1;

                    if (&cnt)
                        phase <= 2'd2;

                end

                default: begin

                    valid_q <= 1'b0;

                end

            endcase

        end

    end


    // ============================================================
    // Device under test  and  reference multiplier
    // ============================================================

    wire signed [15:0] a_s = a_q;
    wire signed [15:0] b_s = b_q;

    wire signed [31:0] p_dadda;

    DADDA_16X16_MULTIPLIER U_DADDA (
        .a       (a_s),
        .b       (b_s),
        .product (p_dadda)
    );

    // Built-in signed multiplier (independent of the Dadda tree)
    wire signed [31:0] p_ref = a_s * b_s;


    // ============================================================
    // Pipeline + compare
    // ============================================================

    reg [31:0] pd_q = 32'd0;
    reg [31:0] pr_q = 32'd0;
    reg        v1   = 1'b0;

    always @(posedge clk) begin
        // SW0 up flips product bit 16 -> deliberate error
        pd_q <= p_dadda ^ {15'd0, i1, 16'd0};
        pr_q <= p_ref;
        v1   <= valid_q;
    end

    reg       fail  = 1'b0;
    reg [2:0] drain = 3'd0;

    always @(posedge clk) begin

        if (restart) begin

            fail  <= 1'b0;
            drain <= 3'd0;

        end

        else begin

            if (v1 && (pd_q != pr_q))
                fail <= 1'b1;

            // wait a few clocks after the last vector so the
            // pipeline is empty before declaring PASS
            if (phase == 2'd2 && drain != 3'd7)
                drain <= drain + 3'd1;

        end

    end


    // ============================================================
    // LEDs
    // ============================================================

    wire running = (phase != 2'd2);
    wire pass    = (drain == 3'd7) && !fail;

    assign led[0]   = running;
    assign led[1]   = pass;
    assign led[2]   = fail;
    assign led[3]   = (phase != 2'd0);
    assign led[7:4] = cnt[RAND_BITS-1:RAND_BITS-4];

endmodule
