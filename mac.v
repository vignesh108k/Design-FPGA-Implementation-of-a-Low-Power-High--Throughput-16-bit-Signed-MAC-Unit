`timescale 1ns/100ps

// ================================================================
// SIGNED 16x16 MAC UNIT
// ================================================================
//
// A : signed 16-bit
// B : signed 16-bit
// Product : signed 32-bit
// Accumulator : signed 33-bit
// Z : signed 32-bit
//
// MAC operation:
//              Z = Z + (A × B)
//
// start = 1 -> perform one MAC operation
// rst   = 1 -> clear accumulator
//
// ================================================================

module MAC_UNIT (
    input  wire               clk,
    input  wire               rst,
    input  wire               start,

    input  wire signed [15:0] a,
    input  wire signed [15:0] b,

    output reg signed [31:0] z,
    output reg               overflow,
    output reg               busy,
    output reg               done
);

    // ============================================================
    // Signed 16x16 multiplier
    // ============================================================

    wire signed [31:0] product;

    DADDA_16X16_MULTIPLIER U1 (
        .a       (a),
        .b       (b),
        .product (product)
    );


    // ============================================================
    // 33-bit accumulator
    // ============================================================

    reg signed [32:0] accumulator;

    reg signed [32:0] product_ext;
    reg signed [32:0] accumulator_next;


    // ============================================================
    // MAC sequential logic
    // ============================================================

    always @(posedge clk) begin

        if (rst) begin

            accumulator <= 33'sd0;
            z           <= 32'sd0;
            overflow    <= 1'b0;
            busy        <= 1'b0;
            done        <= 1'b0;

        end

        else begin

            done <= 1'b0;
            busy <= 1'b0;

            if (start) begin

                busy <= 1'b1;

                // ------------------------------------------------
                // Explicit sign extension of 32-bit product
                // to 33 bits
                // ------------------------------------------------

                product_ext =
                    {{1{product[31]}}, product};

                // ------------------------------------------------
                // Accumulation
                // ------------------------------------------------

                accumulator_next =
                    accumulator + product_ext;

                accumulator <= accumulator_next;

                // ------------------------------------------------
                // 32-bit output
                // ------------------------------------------------

                z <= accumulator_next[31:0];

                // ------------------------------------------------
                // Signed 32-bit overflow
                //
                // Valid 32-bit signed range:
                //
                // -2147483648 to +2147483647
                //
                // If bit 32 differs from sign bit 31,
                // the result does not fit in 32 bits.
                // ------------------------------------------------

                if (accumulator_next[32] !=
                    accumulator_next[31])

                    overflow <= 1'b1;

                else

                    overflow <= 1'b0;

                done <= 1'b1;

            end

        end

    end

endmodule


// ================================================================
// SIGNED 16x16 DADDA MULTIPLIER  (structural, auto-generated)
// ================================================================
//
// Partial products : Baugh-Wooley (signed two's complement)
// Reduction        : Dadda tree, stages (max column height targets) = 13, 9, 6, 4, 3, 2
// Cells used       : 196 full adders, 14 half adders
// Final stage      : one carry-propagate adder (row_a + row_b)
//
// Drop-in replacement: same ports as the old behavioural module.
// ================================================================

module dadda_ha (input wire a, input wire b, output wire sum, output wire cout);
    assign sum  = a ^ b;
    assign cout = a & b;
endmodule

module dadda_fa (input wire a, input wire b, input wire cin, output wire sum, output wire cout);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

module DADDA_16X16_MULTIPLIER (
    input  wire signed [15:0] a,
    input  wire signed [15:0] b,

    output wire signed [31:0] product
);

    // ---------------- Partial products (Baugh-Wooley) ----------------
    wire pp_0_0 = a[0] & b[0];
    wire pp_0_1 = a[0] & b[1];
    wire pp_0_2 = a[0] & b[2];
    wire pp_0_3 = a[0] & b[3];
    wire pp_0_4 = a[0] & b[4];
    wire pp_0_5 = a[0] & b[5];
    wire pp_0_6 = a[0] & b[6];
    wire pp_0_7 = a[0] & b[7];
    wire pp_0_8 = a[0] & b[8];
    wire pp_0_9 = a[0] & b[9];
    wire pp_0_10 = a[0] & b[10];
    wire pp_0_11 = a[0] & b[11];
    wire pp_0_12 = a[0] & b[12];
    wire pp_0_13 = a[0] & b[13];
    wire pp_0_14 = a[0] & b[14];
    wire pp_0_15 = ~(a[0] & b[15]);
    wire pp_1_0 = a[1] & b[0];
    wire pp_1_1 = a[1] & b[1];
    wire pp_1_2 = a[1] & b[2];
    wire pp_1_3 = a[1] & b[3];
    wire pp_1_4 = a[1] & b[4];
    wire pp_1_5 = a[1] & b[5];
    wire pp_1_6 = a[1] & b[6];
    wire pp_1_7 = a[1] & b[7];
    wire pp_1_8 = a[1] & b[8];
    wire pp_1_9 = a[1] & b[9];
    wire pp_1_10 = a[1] & b[10];
    wire pp_1_11 = a[1] & b[11];
    wire pp_1_12 = a[1] & b[12];
    wire pp_1_13 = a[1] & b[13];
    wire pp_1_14 = a[1] & b[14];
    wire pp_1_15 = ~(a[1] & b[15]);
    wire pp_2_0 = a[2] & b[0];
    wire pp_2_1 = a[2] & b[1];
    wire pp_2_2 = a[2] & b[2];
    wire pp_2_3 = a[2] & b[3];
    wire pp_2_4 = a[2] & b[4];
    wire pp_2_5 = a[2] & b[5];
    wire pp_2_6 = a[2] & b[6];
    wire pp_2_7 = a[2] & b[7];
    wire pp_2_8 = a[2] & b[8];
    wire pp_2_9 = a[2] & b[9];
    wire pp_2_10 = a[2] & b[10];
    wire pp_2_11 = a[2] & b[11];
    wire pp_2_12 = a[2] & b[12];
    wire pp_2_13 = a[2] & b[13];
    wire pp_2_14 = a[2] & b[14];
    wire pp_2_15 = ~(a[2] & b[15]);
    wire pp_3_0 = a[3] & b[0];
    wire pp_3_1 = a[3] & b[1];
    wire pp_3_2 = a[3] & b[2];
    wire pp_3_3 = a[3] & b[3];
    wire pp_3_4 = a[3] & b[4];
    wire pp_3_5 = a[3] & b[5];
    wire pp_3_6 = a[3] & b[6];
    wire pp_3_7 = a[3] & b[7];
    wire pp_3_8 = a[3] & b[8];
    wire pp_3_9 = a[3] & b[9];
    wire pp_3_10 = a[3] & b[10];
    wire pp_3_11 = a[3] & b[11];
    wire pp_3_12 = a[3] & b[12];
    wire pp_3_13 = a[3] & b[13];
    wire pp_3_14 = a[3] & b[14];
    wire pp_3_15 = ~(a[3] & b[15]);
    wire pp_4_0 = a[4] & b[0];
    wire pp_4_1 = a[4] & b[1];
    wire pp_4_2 = a[4] & b[2];
    wire pp_4_3 = a[4] & b[3];
    wire pp_4_4 = a[4] & b[4];
    wire pp_4_5 = a[4] & b[5];
    wire pp_4_6 = a[4] & b[6];
    wire pp_4_7 = a[4] & b[7];
    wire pp_4_8 = a[4] & b[8];
    wire pp_4_9 = a[4] & b[9];
    wire pp_4_10 = a[4] & b[10];
    wire pp_4_11 = a[4] & b[11];
    wire pp_4_12 = a[4] & b[12];
    wire pp_4_13 = a[4] & b[13];
    wire pp_4_14 = a[4] & b[14];
    wire pp_4_15 = ~(a[4] & b[15]);
    wire pp_5_0 = a[5] & b[0];
    wire pp_5_1 = a[5] & b[1];
    wire pp_5_2 = a[5] & b[2];
    wire pp_5_3 = a[5] & b[3];
    wire pp_5_4 = a[5] & b[4];
    wire pp_5_5 = a[5] & b[5];
    wire pp_5_6 = a[5] & b[6];
    wire pp_5_7 = a[5] & b[7];
    wire pp_5_8 = a[5] & b[8];
    wire pp_5_9 = a[5] & b[9];
    wire pp_5_10 = a[5] & b[10];
    wire pp_5_11 = a[5] & b[11];
    wire pp_5_12 = a[5] & b[12];
    wire pp_5_13 = a[5] & b[13];
    wire pp_5_14 = a[5] & b[14];
    wire pp_5_15 = ~(a[5] & b[15]);
    wire pp_6_0 = a[6] & b[0];
    wire pp_6_1 = a[6] & b[1];
    wire pp_6_2 = a[6] & b[2];
    wire pp_6_3 = a[6] & b[3];
    wire pp_6_4 = a[6] & b[4];
    wire pp_6_5 = a[6] & b[5];
    wire pp_6_6 = a[6] & b[6];
    wire pp_6_7 = a[6] & b[7];
    wire pp_6_8 = a[6] & b[8];
    wire pp_6_9 = a[6] & b[9];
    wire pp_6_10 = a[6] & b[10];
    wire pp_6_11 = a[6] & b[11];
    wire pp_6_12 = a[6] & b[12];
    wire pp_6_13 = a[6] & b[13];
    wire pp_6_14 = a[6] & b[14];
    wire pp_6_15 = ~(a[6] & b[15]);
    wire pp_7_0 = a[7] & b[0];
    wire pp_7_1 = a[7] & b[1];
    wire pp_7_2 = a[7] & b[2];
    wire pp_7_3 = a[7] & b[3];
    wire pp_7_4 = a[7] & b[4];
    wire pp_7_5 = a[7] & b[5];
    wire pp_7_6 = a[7] & b[6];
    wire pp_7_7 = a[7] & b[7];
    wire pp_7_8 = a[7] & b[8];
    wire pp_7_9 = a[7] & b[9];
    wire pp_7_10 = a[7] & b[10];
    wire pp_7_11 = a[7] & b[11];
    wire pp_7_12 = a[7] & b[12];
    wire pp_7_13 = a[7] & b[13];
    wire pp_7_14 = a[7] & b[14];
    wire pp_7_15 = ~(a[7] & b[15]);
    wire pp_8_0 = a[8] & b[0];
    wire pp_8_1 = a[8] & b[1];
    wire pp_8_2 = a[8] & b[2];
    wire pp_8_3 = a[8] & b[3];
    wire pp_8_4 = a[8] & b[4];
    wire pp_8_5 = a[8] & b[5];
    wire pp_8_6 = a[8] & b[6];
    wire pp_8_7 = a[8] & b[7];
    wire pp_8_8 = a[8] & b[8];
    wire pp_8_9 = a[8] & b[9];
    wire pp_8_10 = a[8] & b[10];
    wire pp_8_11 = a[8] & b[11];
    wire pp_8_12 = a[8] & b[12];
    wire pp_8_13 = a[8] & b[13];
    wire pp_8_14 = a[8] & b[14];
    wire pp_8_15 = ~(a[8] & b[15]);
    wire pp_9_0 = a[9] & b[0];
    wire pp_9_1 = a[9] & b[1];
    wire pp_9_2 = a[9] & b[2];
    wire pp_9_3 = a[9] & b[3];
    wire pp_9_4 = a[9] & b[4];
    wire pp_9_5 = a[9] & b[5];
    wire pp_9_6 = a[9] & b[6];
    wire pp_9_7 = a[9] & b[7];
    wire pp_9_8 = a[9] & b[8];
    wire pp_9_9 = a[9] & b[9];
    wire pp_9_10 = a[9] & b[10];
    wire pp_9_11 = a[9] & b[11];
    wire pp_9_12 = a[9] & b[12];
    wire pp_9_13 = a[9] & b[13];
    wire pp_9_14 = a[9] & b[14];
    wire pp_9_15 = ~(a[9] & b[15]);
    wire pp_10_0 = a[10] & b[0];
    wire pp_10_1 = a[10] & b[1];
    wire pp_10_2 = a[10] & b[2];
    wire pp_10_3 = a[10] & b[3];
    wire pp_10_4 = a[10] & b[4];
    wire pp_10_5 = a[10] & b[5];
    wire pp_10_6 = a[10] & b[6];
    wire pp_10_7 = a[10] & b[7];
    wire pp_10_8 = a[10] & b[8];
    wire pp_10_9 = a[10] & b[9];
    wire pp_10_10 = a[10] & b[10];
    wire pp_10_11 = a[10] & b[11];
    wire pp_10_12 = a[10] & b[12];
    wire pp_10_13 = a[10] & b[13];
    wire pp_10_14 = a[10] & b[14];
    wire pp_10_15 = ~(a[10] & b[15]);
    wire pp_11_0 = a[11] & b[0];
    wire pp_11_1 = a[11] & b[1];
    wire pp_11_2 = a[11] & b[2];
    wire pp_11_3 = a[11] & b[3];
    wire pp_11_4 = a[11] & b[4];
    wire pp_11_5 = a[11] & b[5];
    wire pp_11_6 = a[11] & b[6];
    wire pp_11_7 = a[11] & b[7];
    wire pp_11_8 = a[11] & b[8];
    wire pp_11_9 = a[11] & b[9];
    wire pp_11_10 = a[11] & b[10];
    wire pp_11_11 = a[11] & b[11];
    wire pp_11_12 = a[11] & b[12];
    wire pp_11_13 = a[11] & b[13];
    wire pp_11_14 = a[11] & b[14];
    wire pp_11_15 = ~(a[11] & b[15]);
    wire pp_12_0 = a[12] & b[0];
    wire pp_12_1 = a[12] & b[1];
    wire pp_12_2 = a[12] & b[2];
    wire pp_12_3 = a[12] & b[3];
    wire pp_12_4 = a[12] & b[4];
    wire pp_12_5 = a[12] & b[5];
    wire pp_12_6 = a[12] & b[6];
    wire pp_12_7 = a[12] & b[7];
    wire pp_12_8 = a[12] & b[8];
    wire pp_12_9 = a[12] & b[9];
    wire pp_12_10 = a[12] & b[10];
    wire pp_12_11 = a[12] & b[11];
    wire pp_12_12 = a[12] & b[12];
    wire pp_12_13 = a[12] & b[13];
    wire pp_12_14 = a[12] & b[14];
    wire pp_12_15 = ~(a[12] & b[15]);
    wire pp_13_0 = a[13] & b[0];
    wire pp_13_1 = a[13] & b[1];
    wire pp_13_2 = a[13] & b[2];
    wire pp_13_3 = a[13] & b[3];
    wire pp_13_4 = a[13] & b[4];
    wire pp_13_5 = a[13] & b[5];
    wire pp_13_6 = a[13] & b[6];
    wire pp_13_7 = a[13] & b[7];
    wire pp_13_8 = a[13] & b[8];
    wire pp_13_9 = a[13] & b[9];
    wire pp_13_10 = a[13] & b[10];
    wire pp_13_11 = a[13] & b[11];
    wire pp_13_12 = a[13] & b[12];
    wire pp_13_13 = a[13] & b[13];
    wire pp_13_14 = a[13] & b[14];
    wire pp_13_15 = ~(a[13] & b[15]);
    wire pp_14_0 = a[14] & b[0];
    wire pp_14_1 = a[14] & b[1];
    wire pp_14_2 = a[14] & b[2];
    wire pp_14_3 = a[14] & b[3];
    wire pp_14_4 = a[14] & b[4];
    wire pp_14_5 = a[14] & b[5];
    wire pp_14_6 = a[14] & b[6];
    wire pp_14_7 = a[14] & b[7];
    wire pp_14_8 = a[14] & b[8];
    wire pp_14_9 = a[14] & b[9];
    wire pp_14_10 = a[14] & b[10];
    wire pp_14_11 = a[14] & b[11];
    wire pp_14_12 = a[14] & b[12];
    wire pp_14_13 = a[14] & b[13];
    wire pp_14_14 = a[14] & b[14];
    wire pp_14_15 = ~(a[14] & b[15]);
    wire pp_15_0 = ~(a[15] & b[0]);
    wire pp_15_1 = ~(a[15] & b[1]);
    wire pp_15_2 = ~(a[15] & b[2]);
    wire pp_15_3 = ~(a[15] & b[3]);
    wire pp_15_4 = ~(a[15] & b[4]);
    wire pp_15_5 = ~(a[15] & b[5]);
    wire pp_15_6 = ~(a[15] & b[6]);
    wire pp_15_7 = ~(a[15] & b[7]);
    wire pp_15_8 = ~(a[15] & b[8]);
    wire pp_15_9 = ~(a[15] & b[9]);
    wire pp_15_10 = ~(a[15] & b[10]);
    wire pp_15_11 = ~(a[15] & b[11]);
    wire pp_15_12 = ~(a[15] & b[12]);
    wire pp_15_13 = ~(a[15] & b[13]);
    wire pp_15_14 = ~(a[15] & b[14]);
    wire pp_15_15 = a[15] & b[15];

    // ---------------- Intermediate sum / carry wires ----------------
    wire s1_13_0;
    wire c1_13_0;
    wire s1_14_0;
    wire c1_14_0;
    wire s1_14_1;
    wire c1_14_1;
    wire s1_15_0;
    wire c1_15_0;
    wire s1_15_1;
    wire c1_15_1;
    wire s1_15_2;
    wire c1_15_2;
    wire s1_16_0;
    wire c1_16_0;
    wire s1_16_1;
    wire c1_16_1;
    wire s1_16_2;
    wire c1_16_2;
    wire s1_17_0;
    wire c1_17_0;
    wire s1_17_1;
    wire c1_17_1;
    wire s1_18_0;
    wire c1_18_0;
    wire s2_9_0;
    wire c2_9_0;
    wire s2_10_0;
    wire c2_10_0;
    wire s2_10_1;
    wire c2_10_1;
    wire s2_11_0;
    wire c2_11_0;
    wire s2_11_1;
    wire c2_11_1;
    wire s2_11_2;
    wire c2_11_2;
    wire s2_12_0;
    wire c2_12_0;
    wire s2_12_1;
    wire c2_12_1;
    wire s2_12_2;
    wire c2_12_2;
    wire s2_12_3;
    wire c2_12_3;
    wire s2_13_0;
    wire c2_13_0;
    wire s2_13_1;
    wire c2_13_1;
    wire s2_13_2;
    wire c2_13_2;
    wire s2_13_3;
    wire c2_13_3;
    wire s2_14_0;
    wire c2_14_0;
    wire s2_14_1;
    wire c2_14_1;
    wire s2_14_2;
    wire c2_14_2;
    wire s2_14_3;
    wire c2_14_3;
    wire s2_15_0;
    wire c2_15_0;
    wire s2_15_1;
    wire c2_15_1;
    wire s2_15_2;
    wire c2_15_2;
    wire s2_15_3;
    wire c2_15_3;
    wire s2_16_0;
    wire c2_16_0;
    wire s2_16_1;
    wire c2_16_1;
    wire s2_16_2;
    wire c2_16_2;
    wire s2_16_3;
    wire c2_16_3;
    wire s2_17_0;
    wire c2_17_0;
    wire s2_17_1;
    wire c2_17_1;
    wire s2_17_2;
    wire c2_17_2;
    wire s2_17_3;
    wire c2_17_3;
    wire s2_18_0;
    wire c2_18_0;
    wire s2_18_1;
    wire c2_18_1;
    wire s2_18_2;
    wire c2_18_2;
    wire s2_18_3;
    wire c2_18_3;
    wire s2_19_0;
    wire c2_19_0;
    wire s2_19_1;
    wire c2_19_1;
    wire s2_19_2;
    wire c2_19_2;
    wire s2_19_3;
    wire c2_19_3;
    wire s2_20_0;
    wire c2_20_0;
    wire s2_20_1;
    wire c2_20_1;
    wire s2_20_2;
    wire c2_20_2;
    wire s2_21_0;
    wire c2_21_0;
    wire s2_21_1;
    wire c2_21_1;
    wire s2_22_0;
    wire c2_22_0;
    wire s3_6_0;
    wire c3_6_0;
    wire s3_7_0;
    wire c3_7_0;
    wire s3_7_1;
    wire c3_7_1;
    wire s3_8_0;
    wire c3_8_0;
    wire s3_8_1;
    wire c3_8_1;
    wire s3_8_2;
    wire c3_8_2;
    wire s3_9_0;
    wire c3_9_0;
    wire s3_9_1;
    wire c3_9_1;
    wire s3_9_2;
    wire c3_9_2;
    wire s3_10_0;
    wire c3_10_0;
    wire s3_10_1;
    wire c3_10_1;
    wire s3_10_2;
    wire c3_10_2;
    wire s3_11_0;
    wire c3_11_0;
    wire s3_11_1;
    wire c3_11_1;
    wire s3_11_2;
    wire c3_11_2;
    wire s3_12_0;
    wire c3_12_0;
    wire s3_12_1;
    wire c3_12_1;
    wire s3_12_2;
    wire c3_12_2;
    wire s3_13_0;
    wire c3_13_0;
    wire s3_13_1;
    wire c3_13_1;
    wire s3_13_2;
    wire c3_13_2;
    wire s3_14_0;
    wire c3_14_0;
    wire s3_14_1;
    wire c3_14_1;
    wire s3_14_2;
    wire c3_14_2;
    wire s3_15_0;
    wire c3_15_0;
    wire s3_15_1;
    wire c3_15_1;
    wire s3_15_2;
    wire c3_15_2;
    wire s3_16_0;
    wire c3_16_0;
    wire s3_16_1;
    wire c3_16_1;
    wire s3_16_2;
    wire c3_16_2;
    wire s3_17_0;
    wire c3_17_0;
    wire s3_17_1;
    wire c3_17_1;
    wire s3_17_2;
    wire c3_17_2;
    wire s3_18_0;
    wire c3_18_0;
    wire s3_18_1;
    wire c3_18_1;
    wire s3_18_2;
    wire c3_18_2;
    wire s3_19_0;
    wire c3_19_0;
    wire s3_19_1;
    wire c3_19_1;
    wire s3_19_2;
    wire c3_19_2;
    wire s3_20_0;
    wire c3_20_0;
    wire s3_20_1;
    wire c3_20_1;
    wire s3_20_2;
    wire c3_20_2;
    wire s3_21_0;
    wire c3_21_0;
    wire s3_21_1;
    wire c3_21_1;
    wire s3_21_2;
    wire c3_21_2;
    wire s3_22_0;
    wire c3_22_0;
    wire s3_22_1;
    wire c3_22_1;
    wire s3_22_2;
    wire c3_22_2;
    wire s3_23_0;
    wire c3_23_0;
    wire s3_23_1;
    wire c3_23_1;
    wire s3_23_2;
    wire c3_23_2;
    wire s3_24_0;
    wire c3_24_0;
    wire s3_24_1;
    wire c3_24_1;
    wire s3_25_0;
    wire c3_25_0;
    wire s4_4_0;
    wire c4_4_0;
    wire s4_5_0;
    wire c4_5_0;
    wire s4_5_1;
    wire c4_5_1;
    wire s4_6_0;
    wire c4_6_0;
    wire s4_6_1;
    wire c4_6_1;
    wire s4_7_0;
    wire c4_7_0;
    wire s4_7_1;
    wire c4_7_1;
    wire s4_8_0;
    wire c4_8_0;
    wire s4_8_1;
    wire c4_8_1;
    wire s4_9_0;
    wire c4_9_0;
    wire s4_9_1;
    wire c4_9_1;
    wire s4_10_0;
    wire c4_10_0;
    wire s4_10_1;
    wire c4_10_1;
    wire s4_11_0;
    wire c4_11_0;
    wire s4_11_1;
    wire c4_11_1;
    wire s4_12_0;
    wire c4_12_0;
    wire s4_12_1;
    wire c4_12_1;
    wire s4_13_0;
    wire c4_13_0;
    wire s4_13_1;
    wire c4_13_1;
    wire s4_14_0;
    wire c4_14_0;
    wire s4_14_1;
    wire c4_14_1;
    wire s4_15_0;
    wire c4_15_0;
    wire s4_15_1;
    wire c4_15_1;
    wire s4_16_0;
    wire c4_16_0;
    wire s4_16_1;
    wire c4_16_1;
    wire s4_17_0;
    wire c4_17_0;
    wire s4_17_1;
    wire c4_17_1;
    wire s4_18_0;
    wire c4_18_0;
    wire s4_18_1;
    wire c4_18_1;
    wire s4_19_0;
    wire c4_19_0;
    wire s4_19_1;
    wire c4_19_1;
    wire s4_20_0;
    wire c4_20_0;
    wire s4_20_1;
    wire c4_20_1;
    wire s4_21_0;
    wire c4_21_0;
    wire s4_21_1;
    wire c4_21_1;
    wire s4_22_0;
    wire c4_22_0;
    wire s4_22_1;
    wire c4_22_1;
    wire s4_23_0;
    wire c4_23_0;
    wire s4_23_1;
    wire c4_23_1;
    wire s4_24_0;
    wire c4_24_0;
    wire s4_24_1;
    wire c4_24_1;
    wire s4_25_0;
    wire c4_25_0;
    wire s4_25_1;
    wire c4_25_1;
    wire s4_26_0;
    wire c4_26_0;
    wire s4_26_1;
    wire c4_26_1;
    wire s4_27_0;
    wire c4_27_0;
    wire s5_3_0;
    wire c5_3_0;
    wire s5_4_0;
    wire c5_4_0;
    wire s5_5_0;
    wire c5_5_0;
    wire s5_6_0;
    wire c5_6_0;
    wire s5_7_0;
    wire c5_7_0;
    wire s5_8_0;
    wire c5_8_0;
    wire s5_9_0;
    wire c5_9_0;
    wire s5_10_0;
    wire c5_10_0;
    wire s5_11_0;
    wire c5_11_0;
    wire s5_12_0;
    wire c5_12_0;
    wire s5_13_0;
    wire c5_13_0;
    wire s5_14_0;
    wire c5_14_0;
    wire s5_15_0;
    wire c5_15_0;
    wire s5_16_0;
    wire c5_16_0;
    wire s5_17_0;
    wire c5_17_0;
    wire s5_18_0;
    wire c5_18_0;
    wire s5_19_0;
    wire c5_19_0;
    wire s5_20_0;
    wire c5_20_0;
    wire s5_21_0;
    wire c5_21_0;
    wire s5_22_0;
    wire c5_22_0;
    wire s5_23_0;
    wire c5_23_0;
    wire s5_24_0;
    wire c5_24_0;
    wire s5_25_0;
    wire c5_25_0;
    wire s5_26_0;
    wire c5_26_0;
    wire s5_27_0;
    wire c5_27_0;
    wire s5_28_0;
    wire c5_28_0;
    wire s6_2_0;
    wire c6_2_0;
    wire s6_3_0;
    wire c6_3_0;
    wire s6_4_0;
    wire c6_4_0;
    wire s6_5_0;
    wire c6_5_0;
    wire s6_6_0;
    wire c6_6_0;
    wire s6_7_0;
    wire c6_7_0;
    wire s6_8_0;
    wire c6_8_0;
    wire s6_9_0;
    wire c6_9_0;
    wire s6_10_0;
    wire c6_10_0;
    wire s6_11_0;
    wire c6_11_0;
    wire s6_12_0;
    wire c6_12_0;
    wire s6_13_0;
    wire c6_13_0;
    wire s6_14_0;
    wire c6_14_0;
    wire s6_15_0;
    wire c6_15_0;
    wire s6_16_0;
    wire c6_16_0;
    wire s6_17_0;
    wire c6_17_0;
    wire s6_18_0;
    wire c6_18_0;
    wire s6_19_0;
    wire c6_19_0;
    wire s6_20_0;
    wire c6_20_0;
    wire s6_21_0;
    wire c6_21_0;
    wire s6_22_0;
    wire c6_22_0;
    wire s6_23_0;
    wire c6_23_0;
    wire s6_24_0;
    wire c6_24_0;
    wire s6_25_0;
    wire c6_25_0;
    wire s6_26_0;
    wire c6_26_0;
    wire s6_27_0;
    wire c6_27_0;
    wire s6_28_0;
    wire c6_28_0;
    wire s6_29_0;
    wire c6_29_0;

    // ---------------- Stage 1: reduce every column to height <= 13 ----------------
    dadda_ha u_ha001 (.a(pp_0_13), .b(pp_1_12), .sum(s1_13_0), .cout(c1_13_0));
    dadda_fa u_fa002 (.a(pp_0_14), .b(pp_1_13), .cin(pp_2_12), .sum(s1_14_0), .cout(c1_14_0));
    dadda_ha u_ha003 (.a(pp_3_11), .b(pp_4_10), .sum(s1_14_1), .cout(c1_14_1));
    dadda_fa u_fa004 (.a(pp_0_15), .b(pp_1_14), .cin(pp_2_13), .sum(s1_15_0), .cout(c1_15_0));
    dadda_fa u_fa005 (.a(pp_3_12), .b(pp_4_11), .cin(pp_5_10), .sum(s1_15_1), .cout(c1_15_1));
    dadda_ha u_ha006 (.a(pp_6_9), .b(pp_7_8), .sum(s1_15_2), .cout(c1_15_2));
    dadda_fa u_fa007 (.a(pp_1_15), .b(pp_2_14), .cin(pp_3_13), .sum(s1_16_0), .cout(c1_16_0));
    dadda_fa u_fa008 (.a(pp_4_12), .b(pp_5_11), .cin(pp_6_10), .sum(s1_16_1), .cout(c1_16_1));
    dadda_fa u_fa009 (.a(pp_7_9), .b(pp_8_8), .cin(pp_9_7), .sum(s1_16_2), .cout(c1_16_2));
    dadda_fa u_fa010 (.a(pp_2_15), .b(pp_3_14), .cin(pp_4_13), .sum(s1_17_0), .cout(c1_17_0));
    dadda_fa u_fa011 (.a(pp_5_12), .b(pp_6_11), .cin(pp_7_10), .sum(s1_17_1), .cout(c1_17_1));
    dadda_fa u_fa012 (.a(pp_3_15), .b(pp_4_14), .cin(pp_5_13), .sum(s1_18_0), .cout(c1_18_0));

    // ---------------- Stage 2: reduce every column to height <= 9 ----------------
    dadda_ha u_ha013 (.a(pp_0_9), .b(pp_1_8), .sum(s2_9_0), .cout(c2_9_0));
    dadda_fa u_fa014 (.a(pp_0_10), .b(pp_1_9), .cin(pp_2_8), .sum(s2_10_0), .cout(c2_10_0));
    dadda_ha u_ha015 (.a(pp_3_7), .b(pp_4_6), .sum(s2_10_1), .cout(c2_10_1));
    dadda_fa u_fa016 (.a(pp_0_11), .b(pp_1_10), .cin(pp_2_9), .sum(s2_11_0), .cout(c2_11_0));
    dadda_fa u_fa017 (.a(pp_3_8), .b(pp_4_7), .cin(pp_5_6), .sum(s2_11_1), .cout(c2_11_1));
    dadda_ha u_ha018 (.a(pp_6_5), .b(pp_7_4), .sum(s2_11_2), .cout(c2_11_2));
    dadda_fa u_fa019 (.a(pp_0_12), .b(pp_1_11), .cin(pp_2_10), .sum(s2_12_0), .cout(c2_12_0));
    dadda_fa u_fa020 (.a(pp_3_9), .b(pp_4_8), .cin(pp_5_7), .sum(s2_12_1), .cout(c2_12_1));
    dadda_fa u_fa021 (.a(pp_6_6), .b(pp_7_5), .cin(pp_8_4), .sum(s2_12_2), .cout(c2_12_2));
    dadda_ha u_ha022 (.a(pp_9_3), .b(pp_10_2), .sum(s2_12_3), .cout(c2_12_3));
    dadda_fa u_fa023 (.a(s1_13_0), .b(pp_2_11), .cin(pp_3_10), .sum(s2_13_0), .cout(c2_13_0));
    dadda_fa u_fa024 (.a(pp_4_9), .b(pp_5_8), .cin(pp_6_7), .sum(s2_13_1), .cout(c2_13_1));
    dadda_fa u_fa025 (.a(pp_7_6), .b(pp_8_5), .cin(pp_9_4), .sum(s2_13_2), .cout(c2_13_2));
    dadda_fa u_fa026 (.a(pp_10_3), .b(pp_11_2), .cin(pp_12_1), .sum(s2_13_3), .cout(c2_13_3));
    dadda_fa u_fa027 (.a(s1_14_0), .b(s1_14_1), .cin(pp_5_9), .sum(s2_14_0), .cout(c2_14_0));
    dadda_fa u_fa028 (.a(pp_6_8), .b(pp_7_7), .cin(pp_8_6), .sum(s2_14_1), .cout(c2_14_1));
    dadda_fa u_fa029 (.a(pp_9_5), .b(pp_10_4), .cin(pp_11_3), .sum(s2_14_2), .cout(c2_14_2));
    dadda_fa u_fa030 (.a(pp_12_2), .b(pp_13_1), .cin(pp_14_0), .sum(s2_14_3), .cout(c2_14_3));
    dadda_fa u_fa031 (.a(s1_15_0), .b(s1_15_1), .cin(s1_15_2), .sum(s2_15_0), .cout(c2_15_0));
    dadda_fa u_fa032 (.a(pp_8_7), .b(pp_9_6), .cin(pp_10_5), .sum(s2_15_1), .cout(c2_15_1));
    dadda_fa u_fa033 (.a(pp_11_4), .b(pp_12_3), .cin(pp_13_2), .sum(s2_15_2), .cout(c2_15_2));
    dadda_fa u_fa034 (.a(pp_14_1), .b(pp_15_0), .cin(c1_14_0), .sum(s2_15_3), .cout(c2_15_3));
    dadda_fa u_fa035 (.a(s1_16_0), .b(s1_16_1), .cin(s1_16_2), .sum(s2_16_0), .cout(c2_16_0));
    dadda_fa u_fa036 (.a(pp_10_6), .b(pp_11_5), .cin(pp_12_4), .sum(s2_16_1), .cout(c2_16_1));
    dadda_fa u_fa037 (.a(pp_13_3), .b(pp_14_2), .cin(pp_15_1), .sum(s2_16_2), .cout(c2_16_2));
    dadda_fa u_fa038 (.a(1'b1), .b(c1_15_0), .cin(c1_15_1), .sum(s2_16_3), .cout(c2_16_3));
    dadda_fa u_fa039 (.a(s1_17_0), .b(s1_17_1), .cin(pp_8_9), .sum(s2_17_0), .cout(c2_17_0));
    dadda_fa u_fa040 (.a(pp_9_8), .b(pp_10_7), .cin(pp_11_6), .sum(s2_17_1), .cout(c2_17_1));
    dadda_fa u_fa041 (.a(pp_12_5), .b(pp_13_4), .cin(pp_14_3), .sum(s2_17_2), .cout(c2_17_2));
    dadda_fa u_fa042 (.a(pp_15_2), .b(c1_16_0), .cin(c1_16_1), .sum(s2_17_3), .cout(c2_17_3));
    dadda_fa u_fa043 (.a(s1_18_0), .b(pp_6_12), .cin(pp_7_11), .sum(s2_18_0), .cout(c2_18_0));
    dadda_fa u_fa044 (.a(pp_8_10), .b(pp_9_9), .cin(pp_10_8), .sum(s2_18_1), .cout(c2_18_1));
    dadda_fa u_fa045 (.a(pp_11_7), .b(pp_12_6), .cin(pp_13_5), .sum(s2_18_2), .cout(c2_18_2));
    dadda_fa u_fa046 (.a(pp_14_4), .b(pp_15_3), .cin(c1_17_0), .sum(s2_18_3), .cout(c2_18_3));
    dadda_fa u_fa047 (.a(pp_4_15), .b(pp_5_14), .cin(pp_6_13), .sum(s2_19_0), .cout(c2_19_0));
    dadda_fa u_fa048 (.a(pp_7_12), .b(pp_8_11), .cin(pp_9_10), .sum(s2_19_1), .cout(c2_19_1));
    dadda_fa u_fa049 (.a(pp_10_9), .b(pp_11_8), .cin(pp_12_7), .sum(s2_19_2), .cout(c2_19_2));
    dadda_fa u_fa050 (.a(pp_13_6), .b(pp_14_5), .cin(pp_15_4), .sum(s2_19_3), .cout(c2_19_3));
    dadda_fa u_fa051 (.a(pp_5_15), .b(pp_6_14), .cin(pp_7_13), .sum(s2_20_0), .cout(c2_20_0));
    dadda_fa u_fa052 (.a(pp_8_12), .b(pp_9_11), .cin(pp_10_10), .sum(s2_20_1), .cout(c2_20_1));
    dadda_fa u_fa053 (.a(pp_11_9), .b(pp_12_8), .cin(pp_13_7), .sum(s2_20_2), .cout(c2_20_2));
    dadda_fa u_fa054 (.a(pp_6_15), .b(pp_7_14), .cin(pp_8_13), .sum(s2_21_0), .cout(c2_21_0));
    dadda_fa u_fa055 (.a(pp_9_12), .b(pp_10_11), .cin(pp_11_10), .sum(s2_21_1), .cout(c2_21_1));
    dadda_fa u_fa056 (.a(pp_7_15), .b(pp_8_14), .cin(pp_9_13), .sum(s2_22_0), .cout(c2_22_0));

    // ---------------- Stage 3: reduce every column to height <= 6 ----------------
    dadda_ha u_ha057 (.a(pp_0_6), .b(pp_1_5), .sum(s3_6_0), .cout(c3_6_0));
    dadda_fa u_fa058 (.a(pp_0_7), .b(pp_1_6), .cin(pp_2_5), .sum(s3_7_0), .cout(c3_7_0));
    dadda_ha u_ha059 (.a(pp_3_4), .b(pp_4_3), .sum(s3_7_1), .cout(c3_7_1));
    dadda_fa u_fa060 (.a(pp_0_8), .b(pp_1_7), .cin(pp_2_6), .sum(s3_8_0), .cout(c3_8_0));
    dadda_fa u_fa061 (.a(pp_3_5), .b(pp_4_4), .cin(pp_5_3), .sum(s3_8_1), .cout(c3_8_1));
    dadda_ha u_ha062 (.a(pp_6_2), .b(pp_7_1), .sum(s3_8_2), .cout(c3_8_2));
    dadda_fa u_fa063 (.a(s2_9_0), .b(pp_2_7), .cin(pp_3_6), .sum(s3_9_0), .cout(c3_9_0));
    dadda_fa u_fa064 (.a(pp_4_5), .b(pp_5_4), .cin(pp_6_3), .sum(s3_9_1), .cout(c3_9_1));
    dadda_fa u_fa065 (.a(pp_7_2), .b(pp_8_1), .cin(pp_9_0), .sum(s3_9_2), .cout(c3_9_2));
    dadda_fa u_fa066 (.a(s2_10_0), .b(s2_10_1), .cin(pp_5_5), .sum(s3_10_0), .cout(c3_10_0));
    dadda_fa u_fa067 (.a(pp_6_4), .b(pp_7_3), .cin(pp_8_2), .sum(s3_10_1), .cout(c3_10_1));
    dadda_fa u_fa068 (.a(pp_9_1), .b(pp_10_0), .cin(c2_9_0), .sum(s3_10_2), .cout(c3_10_2));
    dadda_fa u_fa069 (.a(s2_11_0), .b(s2_11_1), .cin(s2_11_2), .sum(s3_11_0), .cout(c3_11_0));
    dadda_fa u_fa070 (.a(pp_8_3), .b(pp_9_2), .cin(pp_10_1), .sum(s3_11_1), .cout(c3_11_1));
    dadda_fa u_fa071 (.a(pp_11_0), .b(c2_10_0), .cin(c2_10_1), .sum(s3_11_2), .cout(c3_11_2));
    dadda_fa u_fa072 (.a(s2_12_0), .b(s2_12_1), .cin(s2_12_2), .sum(s3_12_0), .cout(c3_12_0));
    dadda_fa u_fa073 (.a(s2_12_3), .b(pp_11_1), .cin(pp_12_0), .sum(s3_12_1), .cout(c3_12_1));
    dadda_fa u_fa074 (.a(c2_11_0), .b(c2_11_1), .cin(c2_11_2), .sum(s3_12_2), .cout(c3_12_2));
    dadda_fa u_fa075 (.a(s2_13_0), .b(s2_13_1), .cin(s2_13_2), .sum(s3_13_0), .cout(c3_13_0));
    dadda_fa u_fa076 (.a(s2_13_3), .b(pp_13_0), .cin(c2_12_0), .sum(s3_13_1), .cout(c3_13_1));
    dadda_fa u_fa077 (.a(c2_12_1), .b(c2_12_2), .cin(c2_12_3), .sum(s3_13_2), .cout(c3_13_2));
    dadda_fa u_fa078 (.a(s2_14_0), .b(s2_14_1), .cin(s2_14_2), .sum(s3_14_0), .cout(c3_14_0));
    dadda_fa u_fa079 (.a(s2_14_3), .b(c1_13_0), .cin(c2_13_0), .sum(s3_14_1), .cout(c3_14_1));
    dadda_fa u_fa080 (.a(c2_13_1), .b(c2_13_2), .cin(c2_13_3), .sum(s3_14_2), .cout(c3_14_2));
    dadda_fa u_fa081 (.a(s2_15_0), .b(s2_15_1), .cin(s2_15_2), .sum(s3_15_0), .cout(c3_15_0));
    dadda_fa u_fa082 (.a(s2_15_3), .b(c1_14_1), .cin(c2_14_0), .sum(s3_15_1), .cout(c3_15_1));
    dadda_fa u_fa083 (.a(c2_14_1), .b(c2_14_2), .cin(c2_14_3), .sum(s3_15_2), .cout(c3_15_2));
    dadda_fa u_fa084 (.a(s2_16_0), .b(s2_16_1), .cin(s2_16_2), .sum(s3_16_0), .cout(c3_16_0));
    dadda_fa u_fa085 (.a(s2_16_3), .b(c1_15_2), .cin(c2_15_0), .sum(s3_16_1), .cout(c3_16_1));
    dadda_fa u_fa086 (.a(c2_15_1), .b(c2_15_2), .cin(c2_15_3), .sum(s3_16_2), .cout(c3_16_2));
    dadda_fa u_fa087 (.a(s2_17_0), .b(s2_17_1), .cin(s2_17_2), .sum(s3_17_0), .cout(c3_17_0));
    dadda_fa u_fa088 (.a(s2_17_3), .b(c1_16_2), .cin(c2_16_0), .sum(s3_17_1), .cout(c3_17_1));
    dadda_fa u_fa089 (.a(c2_16_1), .b(c2_16_2), .cin(c2_16_3), .sum(s3_17_2), .cout(c3_17_2));
    dadda_fa u_fa090 (.a(s2_18_0), .b(s2_18_1), .cin(s2_18_2), .sum(s3_18_0), .cout(c3_18_0));
    dadda_fa u_fa091 (.a(s2_18_3), .b(c1_17_1), .cin(c2_17_0), .sum(s3_18_1), .cout(c3_18_1));
    dadda_fa u_fa092 (.a(c2_17_1), .b(c2_17_2), .cin(c2_17_3), .sum(s3_18_2), .cout(c3_18_2));
    dadda_fa u_fa093 (.a(s2_19_0), .b(s2_19_1), .cin(s2_19_2), .sum(s3_19_0), .cout(c3_19_0));
    dadda_fa u_fa094 (.a(s2_19_3), .b(c1_18_0), .cin(c2_18_0), .sum(s3_19_1), .cout(c3_19_1));
    dadda_fa u_fa095 (.a(c2_18_1), .b(c2_18_2), .cin(c2_18_3), .sum(s3_19_2), .cout(c3_19_2));
    dadda_fa u_fa096 (.a(s2_20_0), .b(s2_20_1), .cin(s2_20_2), .sum(s3_20_0), .cout(c3_20_0));
    dadda_fa u_fa097 (.a(pp_14_6), .b(pp_15_5), .cin(c2_19_0), .sum(s3_20_1), .cout(c3_20_1));
    dadda_fa u_fa098 (.a(c2_19_1), .b(c2_19_2), .cin(c2_19_3), .sum(s3_20_2), .cout(c3_20_2));
    dadda_fa u_fa099 (.a(s2_21_0), .b(s2_21_1), .cin(pp_12_9), .sum(s3_21_0), .cout(c3_21_0));
    dadda_fa u_fa100 (.a(pp_13_8), .b(pp_14_7), .cin(pp_15_6), .sum(s3_21_1), .cout(c3_21_1));
    dadda_fa u_fa101 (.a(c2_20_0), .b(c2_20_1), .cin(c2_20_2), .sum(s3_21_2), .cout(c3_21_2));
    dadda_fa u_fa102 (.a(s2_22_0), .b(pp_10_12), .cin(pp_11_11), .sum(s3_22_0), .cout(c3_22_0));
    dadda_fa u_fa103 (.a(pp_12_10), .b(pp_13_9), .cin(pp_14_8), .sum(s3_22_1), .cout(c3_22_1));
    dadda_fa u_fa104 (.a(pp_15_7), .b(c2_21_0), .cin(c2_21_1), .sum(s3_22_2), .cout(c3_22_2));
    dadda_fa u_fa105 (.a(pp_8_15), .b(pp_9_14), .cin(pp_10_13), .sum(s3_23_0), .cout(c3_23_0));
    dadda_fa u_fa106 (.a(pp_11_12), .b(pp_12_11), .cin(pp_13_10), .sum(s3_23_1), .cout(c3_23_1));
    dadda_fa u_fa107 (.a(pp_14_9), .b(pp_15_8), .cin(c2_22_0), .sum(s3_23_2), .cout(c3_23_2));
    dadda_fa u_fa108 (.a(pp_9_15), .b(pp_10_14), .cin(pp_11_13), .sum(s3_24_0), .cout(c3_24_0));
    dadda_fa u_fa109 (.a(pp_12_12), .b(pp_13_11), .cin(pp_14_10), .sum(s3_24_1), .cout(c3_24_1));
    dadda_fa u_fa110 (.a(pp_10_15), .b(pp_11_14), .cin(pp_12_13), .sum(s3_25_0), .cout(c3_25_0));

    // ---------------- Stage 4: reduce every column to height <= 4 ----------------
    dadda_ha u_ha111 (.a(pp_0_4), .b(pp_1_3), .sum(s4_4_0), .cout(c4_4_0));
    dadda_fa u_fa112 (.a(pp_0_5), .b(pp_1_4), .cin(pp_2_3), .sum(s4_5_0), .cout(c4_5_0));
    dadda_ha u_ha113 (.a(pp_3_2), .b(pp_4_1), .sum(s4_5_1), .cout(c4_5_1));
    dadda_fa u_fa114 (.a(s3_6_0), .b(pp_2_4), .cin(pp_3_3), .sum(s4_6_0), .cout(c4_6_0));
    dadda_fa u_fa115 (.a(pp_4_2), .b(pp_5_1), .cin(pp_6_0), .sum(s4_6_1), .cout(c4_6_1));
    dadda_fa u_fa116 (.a(s3_7_0), .b(s3_7_1), .cin(pp_5_2), .sum(s4_7_0), .cout(c4_7_0));
    dadda_fa u_fa117 (.a(pp_6_1), .b(pp_7_0), .cin(c3_6_0), .sum(s4_7_1), .cout(c4_7_1));
    dadda_fa u_fa118 (.a(s3_8_0), .b(s3_8_1), .cin(s3_8_2), .sum(s4_8_0), .cout(c4_8_0));
    dadda_fa u_fa119 (.a(pp_8_0), .b(c3_7_0), .cin(c3_7_1), .sum(s4_8_1), .cout(c4_8_1));
    dadda_fa u_fa120 (.a(s3_9_0), .b(s3_9_1), .cin(s3_9_2), .sum(s4_9_0), .cout(c4_9_0));
    dadda_fa u_fa121 (.a(c3_8_0), .b(c3_8_1), .cin(c3_8_2), .sum(s4_9_1), .cout(c4_9_1));
    dadda_fa u_fa122 (.a(s3_10_0), .b(s3_10_1), .cin(s3_10_2), .sum(s4_10_0), .cout(c4_10_0));
    dadda_fa u_fa123 (.a(c3_9_0), .b(c3_9_1), .cin(c3_9_2), .sum(s4_10_1), .cout(c4_10_1));
    dadda_fa u_fa124 (.a(s3_11_0), .b(s3_11_1), .cin(s3_11_2), .sum(s4_11_0), .cout(c4_11_0));
    dadda_fa u_fa125 (.a(c3_10_0), .b(c3_10_1), .cin(c3_10_2), .sum(s4_11_1), .cout(c4_11_1));
    dadda_fa u_fa126 (.a(s3_12_0), .b(s3_12_1), .cin(s3_12_2), .sum(s4_12_0), .cout(c4_12_0));
    dadda_fa u_fa127 (.a(c3_11_0), .b(c3_11_1), .cin(c3_11_2), .sum(s4_12_1), .cout(c4_12_1));
    dadda_fa u_fa128 (.a(s3_13_0), .b(s3_13_1), .cin(s3_13_2), .sum(s4_13_0), .cout(c4_13_0));
    dadda_fa u_fa129 (.a(c3_12_0), .b(c3_12_1), .cin(c3_12_2), .sum(s4_13_1), .cout(c4_13_1));
    dadda_fa u_fa130 (.a(s3_14_0), .b(s3_14_1), .cin(s3_14_2), .sum(s4_14_0), .cout(c4_14_0));
    dadda_fa u_fa131 (.a(c3_13_0), .b(c3_13_1), .cin(c3_13_2), .sum(s4_14_1), .cout(c4_14_1));
    dadda_fa u_fa132 (.a(s3_15_0), .b(s3_15_1), .cin(s3_15_2), .sum(s4_15_0), .cout(c4_15_0));
    dadda_fa u_fa133 (.a(c3_14_0), .b(c3_14_1), .cin(c3_14_2), .sum(s4_15_1), .cout(c4_15_1));
    dadda_fa u_fa134 (.a(s3_16_0), .b(s3_16_1), .cin(s3_16_2), .sum(s4_16_0), .cout(c4_16_0));
    dadda_fa u_fa135 (.a(c3_15_0), .b(c3_15_1), .cin(c3_15_2), .sum(s4_16_1), .cout(c4_16_1));
    dadda_fa u_fa136 (.a(s3_17_0), .b(s3_17_1), .cin(s3_17_2), .sum(s4_17_0), .cout(c4_17_0));
    dadda_fa u_fa137 (.a(c3_16_0), .b(c3_16_1), .cin(c3_16_2), .sum(s4_17_1), .cout(c4_17_1));
    dadda_fa u_fa138 (.a(s3_18_0), .b(s3_18_1), .cin(s3_18_2), .sum(s4_18_0), .cout(c4_18_0));
    dadda_fa u_fa139 (.a(c3_17_0), .b(c3_17_1), .cin(c3_17_2), .sum(s4_18_1), .cout(c4_18_1));
    dadda_fa u_fa140 (.a(s3_19_0), .b(s3_19_1), .cin(s3_19_2), .sum(s4_19_0), .cout(c4_19_0));
    dadda_fa u_fa141 (.a(c3_18_0), .b(c3_18_1), .cin(c3_18_2), .sum(s4_19_1), .cout(c4_19_1));
    dadda_fa u_fa142 (.a(s3_20_0), .b(s3_20_1), .cin(s3_20_2), .sum(s4_20_0), .cout(c4_20_0));
    dadda_fa u_fa143 (.a(c3_19_0), .b(c3_19_1), .cin(c3_19_2), .sum(s4_20_1), .cout(c4_20_1));
    dadda_fa u_fa144 (.a(s3_21_0), .b(s3_21_1), .cin(s3_21_2), .sum(s4_21_0), .cout(c4_21_0));
    dadda_fa u_fa145 (.a(c3_20_0), .b(c3_20_1), .cin(c3_20_2), .sum(s4_21_1), .cout(c4_21_1));
    dadda_fa u_fa146 (.a(s3_22_0), .b(s3_22_1), .cin(s3_22_2), .sum(s4_22_0), .cout(c4_22_0));
    dadda_fa u_fa147 (.a(c3_21_0), .b(c3_21_1), .cin(c3_21_2), .sum(s4_22_1), .cout(c4_22_1));
    dadda_fa u_fa148 (.a(s3_23_0), .b(s3_23_1), .cin(s3_23_2), .sum(s4_23_0), .cout(c4_23_0));
    dadda_fa u_fa149 (.a(c3_22_0), .b(c3_22_1), .cin(c3_22_2), .sum(s4_23_1), .cout(c4_23_1));
    dadda_fa u_fa150 (.a(s3_24_0), .b(s3_24_1), .cin(pp_15_9), .sum(s4_24_0), .cout(c4_24_0));
    dadda_fa u_fa151 (.a(c3_23_0), .b(c3_23_1), .cin(c3_23_2), .sum(s4_24_1), .cout(c4_24_1));
    dadda_fa u_fa152 (.a(s3_25_0), .b(pp_13_12), .cin(pp_14_11), .sum(s4_25_0), .cout(c4_25_0));
    dadda_fa u_fa153 (.a(pp_15_10), .b(c3_24_0), .cin(c3_24_1), .sum(s4_25_1), .cout(c4_25_1));
    dadda_fa u_fa154 (.a(pp_11_15), .b(pp_12_14), .cin(pp_13_13), .sum(s4_26_0), .cout(c4_26_0));
    dadda_fa u_fa155 (.a(pp_14_12), .b(pp_15_11), .cin(c3_25_0), .sum(s4_26_1), .cout(c4_26_1));
    dadda_fa u_fa156 (.a(pp_12_15), .b(pp_13_14), .cin(pp_14_13), .sum(s4_27_0), .cout(c4_27_0));

    // ---------------- Stage 5: reduce every column to height <= 3 ----------------
    dadda_ha u_ha157 (.a(pp_0_3), .b(pp_1_2), .sum(s5_3_0), .cout(c5_3_0));
    dadda_fa u_fa158 (.a(s4_4_0), .b(pp_2_2), .cin(pp_3_1), .sum(s5_4_0), .cout(c5_4_0));
    dadda_fa u_fa159 (.a(s4_5_0), .b(s4_5_1), .cin(pp_5_0), .sum(s5_5_0), .cout(c5_5_0));
    dadda_fa u_fa160 (.a(s4_6_0), .b(s4_6_1), .cin(c4_5_0), .sum(s5_6_0), .cout(c5_6_0));
    dadda_fa u_fa161 (.a(s4_7_0), .b(s4_7_1), .cin(c4_6_0), .sum(s5_7_0), .cout(c5_7_0));
    dadda_fa u_fa162 (.a(s4_8_0), .b(s4_8_1), .cin(c4_7_0), .sum(s5_8_0), .cout(c5_8_0));
    dadda_fa u_fa163 (.a(s4_9_0), .b(s4_9_1), .cin(c4_8_0), .sum(s5_9_0), .cout(c5_9_0));
    dadda_fa u_fa164 (.a(s4_10_0), .b(s4_10_1), .cin(c4_9_0), .sum(s5_10_0), .cout(c5_10_0));
    dadda_fa u_fa165 (.a(s4_11_0), .b(s4_11_1), .cin(c4_10_0), .sum(s5_11_0), .cout(c5_11_0));
    dadda_fa u_fa166 (.a(s4_12_0), .b(s4_12_1), .cin(c4_11_0), .sum(s5_12_0), .cout(c5_12_0));
    dadda_fa u_fa167 (.a(s4_13_0), .b(s4_13_1), .cin(c4_12_0), .sum(s5_13_0), .cout(c5_13_0));
    dadda_fa u_fa168 (.a(s4_14_0), .b(s4_14_1), .cin(c4_13_0), .sum(s5_14_0), .cout(c5_14_0));
    dadda_fa u_fa169 (.a(s4_15_0), .b(s4_15_1), .cin(c4_14_0), .sum(s5_15_0), .cout(c5_15_0));
    dadda_fa u_fa170 (.a(s4_16_0), .b(s4_16_1), .cin(c4_15_0), .sum(s5_16_0), .cout(c5_16_0));
    dadda_fa u_fa171 (.a(s4_17_0), .b(s4_17_1), .cin(c4_16_0), .sum(s5_17_0), .cout(c5_17_0));
    dadda_fa u_fa172 (.a(s4_18_0), .b(s4_18_1), .cin(c4_17_0), .sum(s5_18_0), .cout(c5_18_0));
    dadda_fa u_fa173 (.a(s4_19_0), .b(s4_19_1), .cin(c4_18_0), .sum(s5_19_0), .cout(c5_19_0));
    dadda_fa u_fa174 (.a(s4_20_0), .b(s4_20_1), .cin(c4_19_0), .sum(s5_20_0), .cout(c5_20_0));
    dadda_fa u_fa175 (.a(s4_21_0), .b(s4_21_1), .cin(c4_20_0), .sum(s5_21_0), .cout(c5_21_0));
    dadda_fa u_fa176 (.a(s4_22_0), .b(s4_22_1), .cin(c4_21_0), .sum(s5_22_0), .cout(c5_22_0));
    dadda_fa u_fa177 (.a(s4_23_0), .b(s4_23_1), .cin(c4_22_0), .sum(s5_23_0), .cout(c5_23_0));
    dadda_fa u_fa178 (.a(s4_24_0), .b(s4_24_1), .cin(c4_23_0), .sum(s5_24_0), .cout(c5_24_0));
    dadda_fa u_fa179 (.a(s4_25_0), .b(s4_25_1), .cin(c4_24_0), .sum(s5_25_0), .cout(c5_25_0));
    dadda_fa u_fa180 (.a(s4_26_0), .b(s4_26_1), .cin(c4_25_0), .sum(s5_26_0), .cout(c5_26_0));
    dadda_fa u_fa181 (.a(s4_27_0), .b(pp_15_12), .cin(c4_26_0), .sum(s5_27_0), .cout(c5_27_0));
    dadda_fa u_fa182 (.a(pp_13_15), .b(pp_14_14), .cin(pp_15_13), .sum(s5_28_0), .cout(c5_28_0));

    // ---------------- Stage 6: reduce every column to height <= 2 ----------------
    dadda_ha u_ha183 (.a(pp_0_2), .b(pp_1_1), .sum(s6_2_0), .cout(c6_2_0));
    dadda_fa u_fa184 (.a(s5_3_0), .b(pp_2_1), .cin(pp_3_0), .sum(s6_3_0), .cout(c6_3_0));
    dadda_fa u_fa185 (.a(s5_4_0), .b(pp_4_0), .cin(c5_3_0), .sum(s6_4_0), .cout(c6_4_0));
    dadda_fa u_fa186 (.a(s5_5_0), .b(c4_4_0), .cin(c5_4_0), .sum(s6_5_0), .cout(c6_5_0));
    dadda_fa u_fa187 (.a(s5_6_0), .b(c4_5_1), .cin(c5_5_0), .sum(s6_6_0), .cout(c6_6_0));
    dadda_fa u_fa188 (.a(s5_7_0), .b(c4_6_1), .cin(c5_6_0), .sum(s6_7_0), .cout(c6_7_0));
    dadda_fa u_fa189 (.a(s5_8_0), .b(c4_7_1), .cin(c5_7_0), .sum(s6_8_0), .cout(c6_8_0));
    dadda_fa u_fa190 (.a(s5_9_0), .b(c4_8_1), .cin(c5_8_0), .sum(s6_9_0), .cout(c6_9_0));
    dadda_fa u_fa191 (.a(s5_10_0), .b(c4_9_1), .cin(c5_9_0), .sum(s6_10_0), .cout(c6_10_0));
    dadda_fa u_fa192 (.a(s5_11_0), .b(c4_10_1), .cin(c5_10_0), .sum(s6_11_0), .cout(c6_11_0));
    dadda_fa u_fa193 (.a(s5_12_0), .b(c4_11_1), .cin(c5_11_0), .sum(s6_12_0), .cout(c6_12_0));
    dadda_fa u_fa194 (.a(s5_13_0), .b(c4_12_1), .cin(c5_12_0), .sum(s6_13_0), .cout(c6_13_0));
    dadda_fa u_fa195 (.a(s5_14_0), .b(c4_13_1), .cin(c5_13_0), .sum(s6_14_0), .cout(c6_14_0));
    dadda_fa u_fa196 (.a(s5_15_0), .b(c4_14_1), .cin(c5_14_0), .sum(s6_15_0), .cout(c6_15_0));
    dadda_fa u_fa197 (.a(s5_16_0), .b(c4_15_1), .cin(c5_15_0), .sum(s6_16_0), .cout(c6_16_0));
    dadda_fa u_fa198 (.a(s5_17_0), .b(c4_16_1), .cin(c5_16_0), .sum(s6_17_0), .cout(c6_17_0));
    dadda_fa u_fa199 (.a(s5_18_0), .b(c4_17_1), .cin(c5_17_0), .sum(s6_18_0), .cout(c6_18_0));
    dadda_fa u_fa200 (.a(s5_19_0), .b(c4_18_1), .cin(c5_18_0), .sum(s6_19_0), .cout(c6_19_0));
    dadda_fa u_fa201 (.a(s5_20_0), .b(c4_19_1), .cin(c5_19_0), .sum(s6_20_0), .cout(c6_20_0));
    dadda_fa u_fa202 (.a(s5_21_0), .b(c4_20_1), .cin(c5_20_0), .sum(s6_21_0), .cout(c6_21_0));
    dadda_fa u_fa203 (.a(s5_22_0), .b(c4_21_1), .cin(c5_21_0), .sum(s6_22_0), .cout(c6_22_0));
    dadda_fa u_fa204 (.a(s5_23_0), .b(c4_22_1), .cin(c5_22_0), .sum(s6_23_0), .cout(c6_23_0));
    dadda_fa u_fa205 (.a(s5_24_0), .b(c4_23_1), .cin(c5_23_0), .sum(s6_24_0), .cout(c6_24_0));
    dadda_fa u_fa206 (.a(s5_25_0), .b(c4_24_1), .cin(c5_24_0), .sum(s6_25_0), .cout(c6_25_0));
    dadda_fa u_fa207 (.a(s5_26_0), .b(c4_25_1), .cin(c5_25_0), .sum(s6_26_0), .cout(c6_26_0));
    dadda_fa u_fa208 (.a(s5_27_0), .b(c4_26_1), .cin(c5_26_0), .sum(s6_27_0), .cout(c6_27_0));
    dadda_fa u_fa209 (.a(s5_28_0), .b(c4_27_0), .cin(c5_27_0), .sum(s6_28_0), .cout(c6_28_0));
    dadda_fa u_fa210 (.a(pp_14_15), .b(pp_15_14), .cin(c5_28_0), .sum(s6_29_0), .cout(c6_29_0));

    // ---------------- Final two rows -> carry-propagate adder ----------------
    wire [31:0] row_a;
    wire [31:0] row_b;
    assign row_a[0] = pp_0_0;
    assign row_b[0] = 1'b0;
    assign row_a[1] = pp_0_1;
    assign row_b[1] = pp_1_0;
    assign row_a[2] = s6_2_0;
    assign row_b[2] = pp_2_0;
    assign row_a[3] = s6_3_0;
    assign row_b[3] = c6_2_0;
    assign row_a[4] = s6_4_0;
    assign row_b[4] = c6_3_0;
    assign row_a[5] = s6_5_0;
    assign row_b[5] = c6_4_0;
    assign row_a[6] = s6_6_0;
    assign row_b[6] = c6_5_0;
    assign row_a[7] = s6_7_0;
    assign row_b[7] = c6_6_0;
    assign row_a[8] = s6_8_0;
    assign row_b[8] = c6_7_0;
    assign row_a[9] = s6_9_0;
    assign row_b[9] = c6_8_0;
    assign row_a[10] = s6_10_0;
    assign row_b[10] = c6_9_0;
    assign row_a[11] = s6_11_0;
    assign row_b[11] = c6_10_0;
    assign row_a[12] = s6_12_0;
    assign row_b[12] = c6_11_0;
    assign row_a[13] = s6_13_0;
    assign row_b[13] = c6_12_0;
    assign row_a[14] = s6_14_0;
    assign row_b[14] = c6_13_0;
    assign row_a[15] = s6_15_0;
    assign row_b[15] = c6_14_0;
    assign row_a[16] = s6_16_0;
    assign row_b[16] = c6_15_0;
    assign row_a[17] = s6_17_0;
    assign row_b[17] = c6_16_0;
    assign row_a[18] = s6_18_0;
    assign row_b[18] = c6_17_0;
    assign row_a[19] = s6_19_0;
    assign row_b[19] = c6_18_0;
    assign row_a[20] = s6_20_0;
    assign row_b[20] = c6_19_0;
    assign row_a[21] = s6_21_0;
    assign row_b[21] = c6_20_0;
    assign row_a[22] = s6_22_0;
    assign row_b[22] = c6_21_0;
    assign row_a[23] = s6_23_0;
    assign row_b[23] = c6_22_0;
    assign row_a[24] = s6_24_0;
    assign row_b[24] = c6_23_0;
    assign row_a[25] = s6_25_0;
    assign row_b[25] = c6_24_0;
    assign row_a[26] = s6_26_0;
    assign row_b[26] = c6_25_0;
    assign row_a[27] = s6_27_0;
    assign row_b[27] = c6_26_0;
    assign row_a[28] = s6_28_0;
    assign row_b[28] = c6_27_0;
    assign row_a[29] = s6_29_0;
    assign row_b[29] = c6_28_0;
    assign row_a[30] = pp_15_15;
    assign row_b[30] = c6_29_0;
    assign row_a[31] = 1'b1;
    assign row_b[31] = 1'b0;

    // Any carry out of the top bit is discarded (result is mod 2^32).
    assign product = row_a + row_b;

endmodule