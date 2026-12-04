`timescale 1ns/1ps

// ================================================================
// POWER-ANALYSIS TESTBENCH FOR MAC_UNIT
// ================================================================
//
// Purpose : create realistic switching activity for SAIF-based
//           power analysis (NOT a pass/fail test).
//
// Activity: after reset, start = 1 continuously and both operands
//           change to new random 16-bit values EVERY clock cycle
//           -> one MAC per clock, heavy (about 50 %) input toggling.
//
// Clock   : 100 MHz (10 ns). Must match the period in the XDC.
//
// Timing  : inputs are changed 1 ns AFTER the rising clock edge,
//           so they have ~9 ns to settle. This matters in
//           post-implementation TIMING simulation (SDF delays).
//
// Length  : 20,000 clock cycles (200 us), then $finish.
//           Capture the SAIF window inside this time.
// ================================================================

module tb_MAC_power;

    reg                clk   = 1'b0;
    reg                rst   = 1'b1;
    reg                start = 1'b0;
    reg  signed [15:0] a     = 16'sd0;
    reg  signed [15:0] b     = 16'sd0;

    wire signed [31:0] z;
    wire               overflow;
    wire               busy;
    wire               done;

    integer i;

    MAC_UNIT DUT (
        .clk      (clk),
        .rst      (rst),
        .start    (start),
        .a        (a),
        .b        (b),
        .z        (z),
        .overflow (overflow),
        .busy     (busy),
        .done     (done)
    );

    // 100 MHz clock
    always #5 clk = ~clk;

    initial begin

        // hold reset for 5 clock cycles
        repeat (5) @(posedge clk);
        #1 rst = 1'b0;

        // one MAC per clock with new random operands each cycle
        start = 1'b1;

        for (i = 0; i < 20000; i = i + 1) begin
            @(posedge clk);
            #1;
            a = $random;
            b = $random;
        end

        start = 1'b0;
        repeat (4) @(posedge clk);

        $finish;

    end

endmodule
