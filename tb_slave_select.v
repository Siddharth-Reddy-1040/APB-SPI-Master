module tb_slave_select();
reg pclk,preset,mstr,spiswai,send_data;
reg [1:0]spi_mode;
reg [11:0] buad_rate_divisor;
wire recieve_data,ss;
wire tip;
parameter cycle =10;
slave_select uut(pclk,preset,mstr,spiswai,spi_mode,send_data,buad_rate_divisor,recieve_data,ss,tip);
initial begin
 	buad_rate_divisor = 4;
	end
always begin
	#(cycle/2);
	pclk = 1'b1;
	#(cycle/2);
	pclk = 1'b0;
	end
task reset();begin
	@(negedge pclk);
	preset =1'b0;
	@(negedge pclk);
	preset =1'b1;
	end
endtask
task initialize();begin
	pclk = 1'b0;
	preset = 1'b1;
	mstr = 1'b0;
	spiswai = 1'b0;
	send_data = 1'b0;
	spi_mode = 2'b00;
	end
endtask
initial begin
	initialize();
	reset();
	mstr =1'b1;
	send_data =1'b1;
	@(negedge pclk);
	send_data =1'b0;
		#350 $finish;
end
endmodule