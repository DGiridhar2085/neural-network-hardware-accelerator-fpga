module tb_cnn_top;
    localparam integer DATA_W=8, ACC_W=32, IN_CH=3, OUT_CH=8;
    localparam integer EXPECTED=135;
    reg clk=0, rstn=0, valid_in=0;
    reg [IN_CH*DATA_W*9-1:0] window;
    reg [OUT_CH*IN_CH*DATA_W*9-1:0] weights;
    wire [OUT_CH-1:0] valid_out;
    wire [OUT_CH*ACC_W-1:0] acc_out;
    integer i, errors;
    always #5 clk=~clk;
    cnn_top #(.DATA_W(DATA_W),.ACC_W(ACC_W),.IN_CH(IN_CH),.OUT_CH(OUT_CH)) dut(
      .clk(clk),.rstn(rstn),.valid_in(valid_in),.window_in(window),.weight_bank(weights),.valid_out(valid_out),.acc_out(acc_out));
    initial begin
      errors=0; window='0; weights='0;
      for(i=0;i<IN_CH;i=i+1) window[i*DATA_W*9 +: DATA_W*9]={8'd1,8'd2,8'd3,8'd4,8'd5,8'd6,8'd7,8'd8,8'd9};
      for(i=0;i<OUT_CH*IN_CH*9;i=i+1) weights[i*DATA_W +: DATA_W]=1;
      repeat(2) @(posedge clk); rstn<=1; @(posedge clk); valid_in<=1; @(posedge clk); valid_in<=0;
      @(posedge clk); #1;
      if(valid_out !== {OUT_CH{1'b1}}) begin $display("ERROR valid_out=%b",valid_out); errors=errors+1; end
      for(i=0;i<OUT_CH;i=i+1) if($signed(acc_out[i*ACC_W +: ACC_W]) !== EXPECTED) begin $display("ERROR output %0d=%0d",i,$signed(acc_out[i*ACC_W +: ACC_W])); errors=errors+1; end
      if(errors==0) $display("PASS: %0d output channels produced %0d",OUT_CH,EXPECTED); else $display("FAIL: %0d error(s)",errors);
      $finish(errors != 0);
    end
endmodule
