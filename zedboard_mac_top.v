`timescale 1ns/100ps

// ============================================================
// ZEDBOARD TOP MODULE
// 4-BIT SIGNED INPUT MAC DEMONSTRATION
// Includes button synchronization/debouncing (button_cond)
// and LED pulse stretching (pulse_stretch)
// ============================================================
//
// SW0-SW3 : 4-bit signed operand A
// SW4-SW7 : 4-bit signed operand B
//
// BTNC     : RESET (debounced level)
// BTNU     : START (debounced single-cycle rising-edge pulse)
//
// LD0-LD3  : MAC result z[3:0]
// LD4      : DONE (stretched ~0.5 s for visibility)
// LD5      : BUSY
// LD6      : OVERFLOW
// LD7      : unused (0)
// ============================================================

module zedboard_mac_top (
    input  wire       clk,        // ZedBoard 100 MHz clock (Y9)
    input  wire       btn_reset,  // BTNC (P16)
    input  wire       btn_start,  // BTNU (T18)
    input  wire [7:0] sw,         // SW0-SW7
    output wire [7:0] led         // LD0-LD7
);

    // --------------------------------------------------------
    // 1. Button conditioning (2-FF sync + 20 ms debounce)
    // --------------------------------------------------------
    wire rst_clean;
    wire start_pulse_raw;
    wire start_pulse;

    button_cond #(
        .DEBOUNCE_CYCLES(2000000) // 20 ms at 100 MHz
    ) U_BTN_RST (
        .clk       (clk),
        .btn_in    (btn_reset),
        .btn_level (rst_clean),
        .btn_pulse ()
    );

    button_cond #(
        .DEBOUNCE_CYCLES(2000000) // 20 ms at 100 MHz
    ) U_BTN_START (
        .clk       (clk),
        .btn_in    (btn_start),
        .btn_level (),
        .btn_pulse (start_pulse_raw)
    );

    assign start_pulse = start_pulse_raw & ~rst_clean;

    // --------------------------------------------------------
    // 2. Switch 2-FF synchronizer (prevents metastability)
    // --------------------------------------------------------
    reg [7:0] sw_meta;
    reg [7:0] sw_sync;

    initial begin
        sw_meta = 8'd0;
        sw_sync = 8'd0;
    end

    always @(posedge clk) begin
        sw_meta <= sw;
        sw_sync <= sw_meta;
    end

    // --------------------------------------------------------
    // 3. 4-bit signed operands -> 16-bit sign extension
    // --------------------------------------------------------
    wire signed [3:0]  a_4bit  = sw_sync[3:0];
    wire signed [3:0]  b_4bit  = sw_sync[7:4];

    wire signed [15:0] a_16bit = {{12{a_4bit[3]}}, a_4bit};
    wire signed [15:0] b_16bit = {{12{b_4bit[3]}}, b_4bit};

    // --------------------------------------------------------
    // 4. MAC Unit instantiation
    // --------------------------------------------------------
    wire signed [31:0] z;
    wire               done;
    wire               busy;
    wire               overflow;

    MAC_UNIT U_MAC (
        .clk      (clk),
        .rst      (rst_clean),
        .start    (start_pulse),
        .a        (a_16bit),
        .b        (b_16bit),
        .z        (z),
        .done     (done),
        .busy     (busy),
        .overflow (overflow)
    );

    // --------------------------------------------------------
    // 5. Stretch 1-cycle DONE pulse (~0.5 s) so LD4 is visible
    // --------------------------------------------------------
    wire done_vis;

    pulse_stretch #(
        .STRETCH_CYCLES(50000000) // 0.5 s at 100 MHz
    ) U_DONE_STRETCH (
        .clk       (clk),
        .rst       (rst_clean),
        .pulse_in  (done),
        .pulse_out (done_vis)
    );

    // --------------------------------------------------------
    // 6. LED mapping
    // --------------------------------------------------------
    assign led[3:0] = z[3:0];
    assign led[4]   = done_vis;
    assign led[5]   = busy;
    assign led[6]   = overflow;
    assign led[7]   = 1'b0;

endmodule


// ============================================================
// BUTTON CONDITIONER: 2-FF Sync + Debouncer + Rising-Edge Pulse
// ============================================================
module button_cond #(
    parameter integer DEBOUNCE_CYCLES = 2000000
) (
    input  wire clk,
    input  wire btn_in,
    output reg  btn_level,
    output reg  btn_pulse
);
    localparam [21:0] MAX_CNT = DEBOUNCE_CYCLES - 1;

    reg        sync_0;
    reg        sync_1;
    reg [21:0] cnt;
    reg        prev_level;

    initial begin
        sync_0     = 1'b0;
        sync_1     = 1'b0;
        cnt        = 22'd0;
        btn_level  = 1'b0;
        prev_level = 1'b0;
        btn_pulse  = 1'b0;
    end

    always @(posedge clk) begin
        // 2-stage synchronizer
        sync_0 <= btn_in;
        sync_1 <= sync_0;

        // Debounce filter
        if (sync_1 == btn_level) begin
            cnt <= 22'd0;
        end else if (cnt == MAX_CNT) begin
            btn_level <= sync_1;
            cnt       <= 22'd0;
        end else begin
            cnt <= cnt + 22'd1;
        end

        // Single-cycle rising-edge pulse
        prev_level <= btn_level;
        btn_pulse  <= btn_level & ~prev_level;
    end
endmodule


// ============================================================
// PULSE STRETCHER: Holds a short pulse high for visible LED
// ============================================================
module pulse_stretch #(
    parameter integer STRETCH_CYCLES = 50000000
) (
    input  wire clk,
    input  wire rst,
    input  wire pulse_in,
    output reg  pulse_out
);
    localparam [25:0] LOAD_VAL = STRETCH_CYCLES - 1;

    reg [25:0] cnt;

    initial begin
        cnt       = 26'd0;
        pulse_out = 1'b0;
    end

    always @(posedge clk) begin
        if (rst) begin
            cnt       <= 26'd0;
            pulse_out <= 1'b0;
        end else if (pulse_in) begin
            cnt       <= LOAD_VAL;
            pulse_out <= 1'b1;
        end else if (cnt != 26'd0) begin
            cnt       <= cnt - 26'd1;
            pulse_out <= 1'b1;
        end else begin
            pulse_out <= 1'b0;
        end
    end
endmodule