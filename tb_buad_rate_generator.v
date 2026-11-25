module tb_buad_rate_generator();
reg pclk,preset_n,cpol_i,cphase_i,ss_i,spiswai_i;
reg [1:0]spi_mode;
reg [2:0]sppr_i,spr_i;
wire sclk_o;
wire miso_recieve,miso_recieve_neg,mosi_send,mosi_send_neg;
wire [11:0]buad_rate_divisor;
parameter cycle=10;
buad_rate_generator uut(pclk,preset_n,spi_mode,spiswai_i,sppr_i,spr_i,cpol_i,cphase_i,ss_i,sclk_o,miso_recieve,miso_recieve_neg,mosi_send,mosi_send_neg,buad_rate_divisor);
always begin
	#(cycle/2);
	pclk=1'b1;
	#(cycle/2);
	pclk=1'b0;
	end
task initialize();begin
	pclk=1'b0;
	preset_n=1'b0;
	sppr_i=0;
	spr_i=0;
	spi_mode=0;
	spiswai_i=0;
	ss_i=0;
	cpol_i=0;
	cphase_i=0;
	end
endtask
task preset();begin
	preset_n=1'b0;
  	#10;
	preset_n=1'b1;
	end
endtask
task mode(input [1:0]a);begin
	@(negedge pclk);
	spi_mode=a;
	end
endtask
task sppr(input [2:0]b);begin
	@(negedge pclk);
	sppr_i=b;
	end
endtask
task spr(input [2:0]c);begin
	@(negedge pclk);
	spr_i=c;
	end
endtask
task ss(input d);begin
	@(negedge pclk);
	ss_i=d;
	end
endtask
initial begin
	initialize();
	preset();
	spiswai_i=1'b0;
	ss(1'b0);
	cpol_i=0;
	cphase_i=1'b1;
	sppr(3'd1);
	spr(3'd0);
	mode(2'b00);
	#30 
	spiswai_i=1'b1;
	mode(2'b01);
	#50 $finish;
	end
endmodule
	

