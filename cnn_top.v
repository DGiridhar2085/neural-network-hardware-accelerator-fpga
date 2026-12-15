// top-level parameterised CNN convolution block.
module cnn_top #(
    parameter integer DATA_W = 8,
    parameter integer ACC_W  = 32,
    parameter integer IN_CH  = 3,
    parameter integer OUT_CH = 8
) (
    input wire clk,
    input wire rstn,
    input wire valid_in,
    input wire [IN_CH*DATA_W*9-1:0] window_in,
    input wire [OUT_CH*IN_CH*DATA_W*9-1:0] weight_bank,
    output wire [OUT_CH-1:0] valid_out,
    output wire [OUT_CH*ACC_W-1:0] acc_out
);
    conv_output #(.DATA_W(DATA_W), .ACC_W(ACC_W), .IN_CH(IN_CH), .OUT_CH(OUT_CH)) u_conv_output (
        .clk(clk), .rstn(rstn), .valid_in(valid_in), .window_in(window_in),
        .weight_bank(weight_bank), .valid_out(valid_out), .acc_out(acc_out)
    );
endmodule
