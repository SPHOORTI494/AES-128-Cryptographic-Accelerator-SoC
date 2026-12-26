// Code your design here
// AES S-Box 256-entry Lookup Table
module aes_sbox (
    input  wire [7:0] in,
    output reg  [7:0] out
);
    always @* begin
        case (in)
            8'h00: out = 8'h63;
            8'h01: out = 8'h7C;
            8'h02: out = 8'h77;
            8'h03: out = 8'h7B;
            8'h04: out = 8'hF2;
            8'h05: out = 8'h6B;
            8'h06: out = 8'h6F;
            8'h07: out = 8'hC5;
            8'h08: out = 8'h30;
            8'h09: out = 8'h01;
            8'h0A: out = 8'h67;
            8'h0B: out = 8'h2B;
            8'h0C: out = 8'hFE;
            8'h0D: out = 8'hD7;
            8'h0E: out = 8'hAB;
            8'h0F: out = 8'h76;
            8'h10: out = 8'hCA;
            8'h11: out = 8'h82;
            8'h12: out = 8'hC9;
            8'h13: out = 8'h7D;
            8'h14: out = 8'hFA;
            8'h15: out = 8'h59;
            8'h16: out = 8'h47;
            8'h17: out = 8'hF0;
            8'h18: out = 8'hAD;
            8'h19: out = 8'hD4;
            8'h1A: out = 8'hA2;
            8'h1B: out = 8'hAF;
            8'h1C: out = 8'h9C;
            8'h1D: out = 8'hA4;
            8'h1E: out = 8'h72;
            8'h1F: out = 8'hC0;
            8'h20: out = 8'hB7;
            8'h21: out = 8'hFD;
            8'h22: out = 8'h93;
            8'h23: out = 8'h26;
            8'h24: out = 8'h36;
            8'h25: out = 8'h3F;
            8'h26: out = 8'hF7;
            8'h27: out = 8'hCC;
            8'h28: out = 8'h34;
            8'h29: out = 8'hA5;
            8'h2A: out = 8'hE5;
            8'h2B: out = 8'hF1;
            8'h2C: out = 8'h71;
            8'h2D: out = 8'hD8;
            8'h2E: out = 8'h31;
            8'h2F: out = 8'h15;
            8'h30: out = 8'h04;
            8'h31: out = 8'hC7;
            8'h32: out = 8'h23;
            8'h33: out = 8'hC3;
            8'h34: out = 8'h18;
            8'h35: out = 8'h96;
            8'h36: out = 8'h05;
            8'h37: out = 8'h9A;
            8'h38: out = 8'h07;
            8'h39: out = 8'h12;
            8'h3A: out = 8'h80;
            8'h3B: out = 8'hE2;
            8'h3C: out = 8'hEB;
            8'h3D: out = 8'h27;
            8'h3E: out = 8'hB2;
            8'h3F: out = 8'h75;
            8'h40: out = 8'h09;
            8'h41: out = 8'h83;
            8'h42: out = 8'h2C;
            8'h43: out = 8'h1A;
            8'h44: out = 8'h1B;
            8'h45: out = 8'h6E;
            8'h46: out = 8'h5A;
            8'h47: out = 8'hA0;
            8'h48: out = 8'h52;
            8'h49: out = 8'h3B;
            8'h4A: out = 8'hD6;
            8'h4B: out = 8'hB3;
            8'h4C: out = 8'h29;
            8'h4D: out = 8'hE3;
            8'h4E: out = 8'h2F;
            8'h4F: out = 8'h84;
            8'h50: out = 8'h53;
            8'h51: out = 8'hD1;
            8'h52: out = 8'h00;
            8'h53: out = 8'hED;
            8'h54: out = 8'h20;
            8'h55: out = 8'hFC;
            8'h56: out = 8'hB1;
            8'h57: out = 8'h5B;
            8'h58: out = 8'h6A;
            8'h59: out = 8'hCB;
            8'h5A: out = 8'hBE;
            8'h5B: out = 8'h39;
            8'h5C: out = 8'h4A;
            8'h5D: out = 8'h4C;
            8'h5E: out = 8'h58;
            8'h5F: out = 8'hCF;
            8'h60: out = 8'hD0;
            8'h61: out = 8'hEF;
            8'h62: out = 8'hAA;
            8'h63: out = 8'hFB;
            8'h64: out = 8'h43;
            8'h65: out = 8'h4D;
            8'h66: out = 8'h33;
            8'h67: out = 8'h85;
            8'h68: out = 8'h45;
            8'h69: out = 8'hF9;
            8'h6A: out = 8'h02;
            8'h6B: out = 8'h7F;
            8'h6C: out = 8'h50;
            8'h6D: out = 8'h3C;
            8'h6E: out = 8'h9F;
            8'h6F: out = 8'hA8;
            8'h70: out = 8'h51;
            8'h71: out = 8'hA3;
            8'h72: out = 8'h40;
            8'h73: out = 8'h8F;
            8'h74: out = 8'h92;
            8'h75: out = 8'h9D;
            8'h76: out = 8'h38;
            8'h77: out = 8'hF5;
            8'h78: out = 8'hBC;
            8'h79: out = 8'hB6;
            8'h7A: out = 8'hDA;
            8'h7B: out = 8'h21;
            8'h7C: out = 8'h10;
            8'h7D: out = 8'hFF;
            8'h7E: out = 8'hF3;
            8'h7F: out = 8'hD2;
            8'h80: out = 8'hCD;
            8'h81: out = 8'h0C;
            8'h82: out = 8'h13;
            8'h83: out = 8'hEC;
            8'h84: out = 8'h5F;
            8'h85: out = 8'h97;
            8'h86: out = 8'h44;
            8'h87: out = 8'h17;
            8'h88: out = 8'hC4;
            8'h89: out = 8'hA7;
            8'h8A: out = 8'h7E;
            8'h8B: out = 8'h3D;
            8'h8C: out = 8'h64;
            8'h8D: out = 8'h5D;
            8'h8E: out = 8'h19;
            8'h8F: out = 8'h73;
            8'h90: out = 8'h60;
            8'h91: out = 8'h81;
            8'h92: out = 8'h4F;
            8'h93: out = 8'hDC;
            8'h94: out = 8'h22;
            8'h95: out = 8'h2A;
            8'h96: out = 8'h90;
            8'h97: out = 8'h88;
            8'h98: out = 8'h46;
            8'h99: out = 8'hEE;
            8'h9A: out = 8'hB8;
            8'h9B: out = 8'h14;
            8'h9C: out = 8'hDE;
            8'h9D: out = 8'h5E;
            8'h9E: out = 8'h0B;
            8'h9F: out = 8'hDB;
            8'hA0: out = 8'hE0;
            8'hA1: out = 8'h32;
            8'hA2: out = 8'h3A;
            8'hA3: out = 8'h0A;
            8'hA4: out = 8'h49;
            8'hA5: out = 8'h06;
            8'hA6: out = 8'h24;
            8'hA7: out = 8'h5C;
            8'hA8: out = 8'hC2;
            8'hA9: out = 8'hD3;
            8'hAA: out = 8'hAC;
            8'hAB: out = 8'h62;
            8'hAC: out = 8'h91;
            8'hAD: out = 8'h95;
            8'hAE: out = 8'hE4;
            8'hAF: out = 8'h79;
            8'hB0: out = 8'hE7;
            8'hB1: out = 8'hC8;
            8'hB2: out = 8'h37;
            8'hB3: out = 8'h6D;
            8'hB4: out = 8'h8D;
            8'hB5: out = 8'hD5;
            8'hB6: out = 8'h4E;
            8'hB7: out = 8'hA9;
            8'hB8: out = 8'h6C;
            8'hB9: out = 8'h56;
            8'hBA: out = 8'hF4;
            8'hBB: out = 8'hEA;
            8'hBC: out = 8'h65;
            8'hBD: out = 8'h7A;
            8'hBE: out = 8'hAE;
            8'hBF: out = 8'h08;
            8'hC0: out = 8'hBA;
            8'hC1: out = 8'h78;
            8'hC2: out = 8'h25;
            8'hC3: out = 8'h2E;
            8'hC4: out = 8'h1C;
            8'hC5: out = 8'hA6;
            8'hC6: out = 8'hB4;
            8'hC7: out = 8'hC6;
            8'hC8: out = 8'hE8;
            8'hC9: out = 8'hDD;
            8'hCA: out = 8'h74;
            8'hCB: out = 8'h1F;
            8'hCC: out = 8'h4B;
            8'hCD: out = 8'hBD;
            8'hCE: out = 8'h8B;
            8'hCF: out = 8'h8A;
            8'hD0: out = 8'h70;
            8'hD1: out = 8'h3E;
            8'hD2: out = 8'hB5;
            8'hD3: out = 8'h66;
            8'hD4: out = 8'h48;
            8'hD5: out = 8'h03;
            8'hD6: out = 8'hF6;
            8'hD7: out = 8'h0E;
            8'hD8: out = 8'h61;
            8'hD9: out = 8'h35;
            8'hDA: out = 8'h57;
            8'hDB: out = 8'hB9;
            8'hDC: out = 8'h86;
            8'hDD: out = 8'hC1;
            8'hDE: out = 8'h1D;
            8'hDF: out = 8'h9E;
            8'hE0: out = 8'hE1;
            8'hE1: out = 8'hF8;
            8'hE2: out = 8'h98;
            8'hE3: out = 8'h11;
            8'hE4: out = 8'h69;
            8'hE5: out = 8'hD9;
            8'hE6: out = 8'h8E;
            8'hE7: out = 8'h94;
            8'hE8: out = 8'h9B;
            8'hE9: out = 8'h1E;
            8'hEA: out = 8'h87;
            8'hEB: out = 8'hE9;
            8'hEC: out = 8'hCE;
            8'hED: out = 8'h55;
            8'hEE: out = 8'h28;
            8'hEF: out = 8'hDF;
            8'hF0: out = 8'h8C;
            8'hF1: out = 8'hA1;
            8'hF2: out = 8'h89;
            8'hF3: out = 8'h0D;
            8'hF4: out = 8'hBF;
            8'hF5: out = 8'hE6;
            8'hF6: out = 8'h42;
            8'hF7: out = 8'h68;
            8'hF8: out = 8'h41;
            8'hF9: out = 8'h99;
            8'hFA: out = 8'h2D;
            8'hFB: out = 8'h0F;
            8'hFC: out = 8'hB0;
            8'hFD: out = 8'h54;
            8'hFE: out = 8'hBB;
            8'hFF: out = 8'h16;
            default: out = 8'h00;
        endcase
    end
endmodule
// SubBytes module - 16 parallel AES S-Box instantiations
module sub_bytes (
    input  wire [127:0] in,
    output wire [127:0] out
);
    aes_sbox sbox_0 (.in(in[127:120]), .out(out[127:120]));
    aes_sbox sbox_1 (.in(in[119:112]), .out(out[119:112]));
    aes_sbox sbox_2 (.in(in[111:104]), .out(out[111:104]));
    aes_sbox sbox_3 (.in(in[103:96]), .out(out[103:96]));
    aes_sbox sbox_4 (.in(in[95:88]), .out(out[95:88]));
    aes_sbox sbox_5 (.in(in[87:80]), .out(out[87:80]));
    aes_sbox sbox_6 (.in(in[79:72]), .out(out[79:72]));
    aes_sbox sbox_7 (.in(in[71:64]), .out(out[71:64]));
    aes_sbox sbox_8 (.in(in[63:56]), .out(out[63:56]));
    aes_sbox sbox_9 (.in(in[55:48]), .out(out[55:48]));
    aes_sbox sbox_10 (.in(in[47:40]), .out(out[47:40]));
    aes_sbox sbox_11 (.in(in[39:32]), .out(out[39:32]));
    aes_sbox sbox_12 (.in(in[31:24]), .out(out[31:24]));
    aes_sbox sbox_13 (.in(in[23:16]), .out(out[23:16]));
    aes_sbox sbox_14 (.in(in[15:8]), .out(out[15:8]));
    aes_sbox sbox_15 (.in(in[7:0]), .out(out[7:0]));
endmodule
// ShiftRows module - Pure interconnect wiring (0 standard cells / 0 area!)
module shift_rows (
    input  wire [127:0] in,
    output wire [127:0] out
);
    // Row 0: No shift (bytes 0, 4, 8, 12)
    assign out[127:120] = in[127:120];
    assign out[95:88]   = in[95:88];
    assign out[63:56]   = in[63:56];
    assign out[31:24]   = in[31:24];

    // Row 1: Shift left by 1 (bytes 1, 5, 9, 13 -> 5, 9, 13, 1)
    assign out[119:112] = in[87:80];
    assign out[87:80]   = in[55:48];
    assign out[55:48]   = in[23:16];
    assign out[23:16]   = in[119:112];

    // Row 2: Shift left by 2 (bytes 2, 6, 10, 14 -> 10, 14, 2, 6)
    assign out[111:104] = in[47:40];
    assign out[79:72]   = in[15:8];
    assign out[47:40]   = in[111:104];
    assign out[15:8]    = in[79:72];

    // Row 3: Shift left by 3 (bytes 3, 7, 11, 15 -> 15, 3, 7, 11)
    assign out[103:96]  = in[7:0];
    assign out[71:64]   = in[103:96];
    assign out[39:32]   = in[71:64];
    assign out[7:0]     = in[39:32];
endmodule
// Galois Field GF(2^8) multiplication by 2 (xtime)
module gf_mult2 (
    input  wire [7:0] in,
    output wire [7:0] out
);
    assign out = (in[7]) ? ((in << 1) ^ 8'h1B) : (in << 1);
endmodule
// Galois Field GF(2^8) multiplication by 3
module gf_mult3 (
    input  wire [7:0] in,
    output wire [7:0] out
);
    wire [7:0] mult2;
    gf_mult2 u_mult2 (.in(in), .out(mult2));
    assign out = mult2 ^ in;
endmodule
// Single column MixColumns matrix multiplication in GF(2^8)
module mix_column (
    input  wire [31:0] in,
    output wire [31:0] out
);
    wire [7:0] b0 = in[31:24];
    wire [7:0] b1 = in[23:16];
    wire [7:0] b2 = in[15:8];
    wire [7:0] b3 = in[7:0];

    wire [7:0] mb0_2, mb1_2, mb2_2, mb3_2;
    wire [7:0] mb0_3, mb1_3, mb2_3, mb3_3;

    gf_mult2 m02 (.in(b0), .out(mb0_2));
    gf_mult2 m12 (.in(b1), .out(mb1_2));
    gf_mult2 m22 (.in(b2), .out(mb2_2));
    gf_mult2 m32 (.in(b3), .out(mb3_2));

    gf_mult3 m03 (.in(b0), .out(mb0_3));
    gf_mult3 m13 (.in(b1), .out(mb1_3));
    gf_mult3 m23 (.in(b2), .out(mb2_3));
    gf_mult3 m33 (.in(b3), .out(mb3_3));

    assign out[31:24] = mb0_2 ^ mb1_3 ^ b2    ^ b3;
    assign out[23:16] = b0    ^ mb1_2 ^ mb2_3 ^ b3;
    assign out[15:8]  = b0    ^ b1    ^ mb2_2 ^ mb3_3;
    assign out[7:0]   = mb0_3 ^ b1    ^ b2    ^ mb3_2;
endmodule
// MixColumns - 4 parallel columns
module mix_columns (
    input  wire [127:0] in,
    output wire [127:0] out
);
    mix_column col_0 (.in(in[127:96]), .out(out[127:96]));
    mix_column col_1 (.in(in[95:64]), .out(out[95:64]));
    mix_column col_2 (.in(in[63:32]), .out(out[63:32]));
    mix_column col_3 (.in(in[31:0]), .out(out[31:0]));
endmodule
// AddRoundKey - 128-bit bitwise XOR
module add_round_key (
    input  wire [127:0] state_in,
    input  wire [127:0] round_key,
    output wire [127:0] state_out
);
    assign state_out = state_in ^ round_key;
endmodule
// AES Encryption Round (SubBytes -> ShiftRows -> MixColumns (optional) -> AddRoundKey)
module aes_enc_round (
    input  wire [127:0] state_in,
    input  wire [127:0] round_key,
    input  wire         is_final_round,
    output wire [127:0] state_out
);
    wire [127:0] sub_out;
    wire [127:0] shift_out;
    wire [127:0] mix_out;
    wire [127:0] add_in;

    sub_bytes   u_sub   (.in(state_in),  .out(sub_out));
    shift_rows  u_shift (.in(sub_out),   .out(shift_out));
    mix_columns u_mix   (.in(shift_out), .out(mix_out));

    assign add_in = is_final_round ? shift_out : mix_out;
    add_round_key u_add (.state_in(add_in), .round_key(round_key), .state_out(state_out));
endmodule
// Iterative 1-Round Key Expansion for AES-128
module key_expand (
    input  wire [127:0] prev_key,
    input  wire [3:0]   round_num,
    output wire [127:0] next_key
);
    wire [31:0] w0 = prev_key[127:96];
    wire [31:0] w1 = prev_key[95:64];
    wire [31:0] w2 = prev_key[63:32];
    wire [31:0] w3 = prev_key[31:0];

    wire [7:0] rcon;
    assign rcon = (round_num == 4'd1)  ? 8'h01 :
                  (round_num == 4'd2)  ? 8'h02 :
                  (round_num == 4'd3)  ? 8'h04 :
                  (round_num == 4'd4)  ? 8'h08 :
                  (round_num == 4'd5)  ? 8'h10 :
                  (round_num == 4'd6)  ? 8'h20 :
                  (round_num == 4'd7)  ? 8'h40 :
                  (round_num == 4'd8)  ? 8'h80 :
                  (round_num == 4'd9)  ? 8'h1B :
                  (round_num == 4'd10) ? 8'h36 : 8'h00;

    wire [31:0] sub_w;
    aes_sbox sb0 (.in(w3[23:16]), .out(sub_w[31:24]));
    aes_sbox sb1 (.in(w3[15:8]),  .out(sub_w[23:16]));
    aes_sbox sb2 (.in(w3[7:0]),   .out(sub_w[15:8]));
    aes_sbox sb3 (.in(w3[31:24]), .out(sub_w[7:0]));

    wire [31:0] w4 = w0 ^ sub_w ^ {rcon, 24'h000000};
    wire [31:0] w5 = w1 ^ w4;
    wire [31:0] w6 = w2 ^ w5;
    wire [31:0] w7 = w3 ^ w6;

    assign next_key = {w4, w5, w6, w7};
endmodule
// AES Core - Iterative 11-cycle architecture (@50MHz = 220ns) with Pipelined Key Expansion
module aes_core (
    input  wire         clk,
    input  wire         rst_n,
    input  wire         start,
    input  wire [127:0] key,
    input  wire [127:0] plaintext,
    output reg  [127:0] ciphertext,
    output reg          done,
    output reg          busy
);
    reg [3:0]   round_num;
    reg [127:0] current_state;
    reg [127:0] current_round_key;

    wire [127:0] next_round_key;
    key_expand u_key_expand (
        .prev_key(current_round_key),
        .round_num(round_num),
        .next_key(next_round_key)
    );

    wire is_final_round = (round_num == 4'd10);
    wire [127:0] round_out;
    aes_enc_round u_enc_round (
        .state_in(current_state),
        .round_key(next_round_key),
        .is_final_round(is_final_round),
        .state_out(round_out)
    );

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            round_num         <= 4'd0;
            current_state     <= 128'd0;
            current_round_key <= 128'd0;
            ciphertext        <= 128'd0;
            done              <= 1'b0;
            busy              <= 1'b0;
        end else begin
            if (start && !busy) begin
                busy              <= 1'b1;
                done              <= 1'b0;
                round_num         <= 4'd1;
                current_state     <= plaintext ^ key; // Round 0 AddRoundKey
                current_round_key <= key;
            end else if (busy) begin
                if (round_num < 4'd10) begin
                    current_state     <= round_out;
                    current_round_key <= next_round_key;
                    round_num         <= round_num + 4'd1;
                end else if (round_num == 4'd10) begin
                    ciphertext <= round_out;
                    done       <= 1'b1;
                    busy       <= 1'b0;
                    round_num  <= 4'd0;
                end
            end else begin
                done <= 1'b0;
            end
        end
    end
endmodule
// UART Receiver - 2-FF Synchronizer, 115200 baud @ 50MHz (BAUD_DIV=434)
module uart_rx #(
    parameter BAUD_DIV = 434
)(
    input  wire       clk,
    input  wire       rst_n,
    input  wire       rx,
    output reg  [7:0] data_out,
    output reg        valid
);
    reg rx_sync1, rx_sync2;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_sync1 <= 1'b1;
            rx_sync2 <= 1'b1;
        end else begin
            rx_sync1 <= rx;
            rx_sync2 <= rx_sync1;
        end
    end

    reg [15:0] baud_cnt;
    reg [3:0]  bit_cnt;
    reg [1:0]  state; // 0: IDLE, 1: START, 2: DATA, 3: STOP

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state    <= 2'd0;
            baud_cnt <= 16'd0;
            bit_cnt  <= 4'd0;
            data_out <= 8'd0;
            valid    <= 1'b0;
        end else begin
            valid <= 1'b0;
            case (state)
                2'd0: begin // IDLE
                    if (!rx_sync2) begin
                        state    <= 2'd1;
                        baud_cnt <= BAUD_DIV / 2;
                    end
                end
                2'd1: begin // START
                    if (baud_cnt == 0) begin
                        if (!rx_sync2) begin
                            state    <= 2'd2;
                            baud_cnt <= BAUD_DIV;
                            bit_cnt  <= 0;
                        end else begin
                            state <= 2'd0;
                        end
                    end else begin
                        baud_cnt <= baud_cnt - 1;
                    end
                end
                2'd2: begin // DATA
                    if (baud_cnt == 0) begin
                        data_out[bit_cnt] <= rx_sync2;
                        baud_cnt          <= BAUD_DIV;
                        if (bit_cnt == 7) begin
                            state <= 2'd3;
                        end else begin
                            bit_cnt <= bit_cnt + 1;
                        end
                    end else begin
                        baud_cnt <= baud_cnt - 1;
                    end
                end
                2'd3: begin // STOP
                    if (baud_cnt == 0) begin
                        valid <= 1'b1;
                        state <= 2'd0;
                    end else begin
                        baud_cnt <= baud_cnt - 1;
                    end
                end
            endcase
        end
    end
endmodule
// UART Transmitter - 115200 baud @ 50MHz (BAUD_DIV=434)
module uart_tx #(
    parameter BAUD_DIV = 434
)(
    input  wire       clk,
    input  wire       rst_n,
    input  wire       start,
    input  wire [7:0] data_in,
    output reg        tx,
    output reg        busy
);
    reg [15:0] baud_cnt;
    reg [3:0]  bit_cnt;
    reg [9:0]  shift_reg;
    reg        state; // 0: IDLE, 1: TX

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state     <= 1'b0;
            baud_cnt  <= 16'd0;
            bit_cnt   <= 4'd0;
            shift_reg <= 10'h3FF;
            tx        <= 1'b1;
            busy      <= 1'b0;
        end else begin
            case (state)
                1'b0: begin // IDLE
                    tx   <= 1'b1;
                    busy <= 1'b0;
                    if (start) begin
                        state     <= 1'b1;
                        shift_reg <= {1'b1, data_in, 1'b0}; // Stop, data, Start
                        baud_cnt  <= BAUD_DIV;
                        bit_cnt   <= 0;
                        busy      <= 1'b1;
                    end
                end
                1'b1: begin // TX
                    tx <= shift_reg[0];
                    if (baud_cnt == 0) begin
                        baud_cnt <= BAUD_DIV;
                        shift_reg <= {1'b1, shift_reg[9:1]};
                        if (bit_cnt == 9) begin
                            state <= 1'b0;
                            busy  <= 1'b0;
                        end else begin
                            bit_cnt <= bit_cnt + 1;
                        end
                    end else begin
                        baud_cnt <= baud_cnt - 1;
                    end
                end
            endcase
        end
    end
endmodule
// AES-128 Crypto Accelerator SoC Top Level
// UART Protocol: 0xAE (cmd) -> 16B key -> 16B plaintext -> 11-cycle encryption -> status 0x55 -> 0xAA -> 16B ciphertext
module aes_soc (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       uart_rx_pin,
    output wire       uart_tx_pin,
    output reg        led_busy,
    output reg        led_done,
    output reg        led_error,
    output reg  [7:0] led_data
);
    wire [7:0] rx_data;
    wire       rx_valid;
    wire       tx_busy;
    reg        tx_start;
    reg  [7:0] tx_data;

    uart_rx #(434) u_rx (.clk(clk), .rst_n(rst_n), .rx(uart_rx_pin), .data_out(rx_data), .valid(rx_valid));
    uart_tx #(434) u_tx (.clk(clk), .rst_n(rst_n), .start(tx_start), .data_in(tx_data), .tx(uart_tx_pin), .busy(tx_busy));

    reg         aes_start;
    reg [127:0] aes_key;
    reg [127:0] aes_plain;
    wire [127:0] aes_cipher;
    wire        aes_done;
    wire        aes_busy;

    aes_core u_aes (
        .clk(clk),
        .rst_n(rst_n),
        .start(aes_start),
        .key(aes_key),
        .plaintext(aes_plain),
        .ciphertext(aes_cipher),
        .done(aes_done),
        .busy(aes_busy)
    );

    reg [3:0] state; // FSM
    reg [4:0] byte_cnt;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state     <= 4'd0;
            byte_cnt  <= 5'd0;
            aes_start <= 1'b0;
            aes_key   <= 128'd0;
            aes_plain <= 128'd0;
            tx_start  <= 1'b0;
            tx_data   <= 8'd0;
            led_busy  <= 1'b0;
            led_done  <= 1'b0;
            led_error <= 1'b0;
            led_data  <= 8'd0;
        end else begin
            tx_start <= 1'b0;
            aes_start <= 1'b0;
            led_busy <= aes_busy;
            case (state)
                4'd0: begin // IDLE - wait for 0xAE
                    led_done <= 1'b0;
                    if (rx_valid) begin
                        if (rx_data == 8'hAE) begin
                            state    <= 4'd1;
                            byte_cnt <= 5'd0;
                            led_error <= 1'b0;
                        end else begin
                            led_error <= 1'b1;
                        end
                    end
                end
                4'd1: begin // LOAD KEY (16 bytes, MSB first)
                    if (rx_valid) begin
                        aes_key  <= {aes_key[119:0], rx_data};
                        byte_cnt <= byte_cnt + 1;
                        if (byte_cnt == 5'd15) begin
                            state    <= 4'd2;
                            byte_cnt <= 5'd0;
                        end
                    end
                end
                4'd2: begin // LOAD PLAINTEXT (16 bytes, MSB first)
                    if (rx_valid) begin
                        aes_plain <= {aes_plain[119:0], rx_data};
                        byte_cnt  <= byte_cnt + 1;
                        if (byte_cnt == 5'd15) begin
                            state     <= 4'd3;
                            aes_start <= 1'b1;
                        end
                    end
                end
                4'd3: begin // WAIT AES
                    if (aes_done) begin
                        state    <= 4'd4;
                        byte_cnt <= 5'd0;
                        led_done <= 1'b1;
                        led_data <= aes_cipher[7:0]; // Last byte of cipher on LEDs
                    end
                end
                4'd4: begin // SEND STATUS 0xAA
                    if (!tx_busy && !tx_start) begin
                        tx_data  <= 8'hAA;
                        tx_start <= 1'b1;
                        state    <= 4'd5;
                        byte_cnt <= 5'd0;
                    end
                end
                4'd5: begin // SEND CIPHERTEXT (16 bytes, MSB first)
                    if (!tx_busy && !tx_start) begin
                        case (byte_cnt)
                            5'd0:  tx_data <= aes_cipher[127:120];
                            5'd1:  tx_data <= aes_cipher[119:112];
                            5'd2:  tx_data <= aes_cipher[111:104];
                            5'd3:  tx_data <= aes_cipher[103:96];
                            5'd4:  tx_data <= aes_cipher[95:88];
                            5'd5:  tx_data <= aes_cipher[87:80];
                            5'd6:  tx_data <= aes_cipher[79:72];
                            5'd7:  tx_data <= aes_cipher[71:64];
                            5'd8:  tx_data <= aes_cipher[63:56];
                            5'd9:  tx_data <= aes_cipher[55:48];
                            5'd10: tx_data <= aes_cipher[47:40];
                            5'd11: tx_data <= aes_cipher[39:32];
                            5'd12: tx_data <= aes_cipher[31:24];
                            5'd13: tx_data <= aes_cipher[23:16];
                            5'd14: tx_data <= aes_cipher[15:8];
                            5'd15: tx_data <= aes_cipher[7:0];
                            default: tx_data <= 8'd0;
                        endcase
                        tx_start <= 1'b1;
                        if (byte_cnt == 5'd15) begin
                            state <= 4'd0;
                        end else begin
                            byte_cnt <= byte_cnt + 1;
                        end
                    end
                end
            endcase
        end
    end
endmodule
