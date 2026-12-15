// Replicates the convolution channel across OUT_CH filters.
module conv_output #(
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
    genvar out_ch;
    generate
        for (out_ch = 0; out_ch < OUT_CH; out_ch = out_ch + 1) begin : g_output
            conv_channel #(.DATA_W(DATA_W), .ACC_W(ACC_W), .IN_CH(IN_CH)) u_channel (
                .clk(clk), .rstn(rstn), .valid_in(valid_in), .window_in(window_in),
                .weight_in(weight_bank[(IN_CH*DATA_W*9*(OUT_CH-out_ch))-1 -: (IN_CH*DATA_W*9)]),
                .valid_out(valid_out[out_ch]),
                .acc_sum(acc_out[(ACC_W*(OUT_CH-out_ch))-1 -: ACC_W])
            );
        end
    endgenerate
endmodule
