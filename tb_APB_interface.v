module tb_APB_interface();
reg pclk,preset,pwrite_i,psel_i,penable_i,ss_i,recieve_data,tip_i;
reg [7:0] miso_data_i;
reg [2:0] paddr_i;
reg [7:0] pwdata_i;
wire mstr_o,cpol_o,cphase_o,lsbfe_o,spiswai_o,pready_o,pslverr_o;
wire send_data_o,spi_interrupt_req_o;
wire [7:0] prdata_o;
wire [7:0] mosi_data_o;
wire [2:0]sppr_o,spr_o;
wire [1:0]spi_mode_o;
parameter cycle =10;
APB_interface uut(pclk,preset,paddr_i,pwrite_i,psel_i,penable_i,pwdata_i,ss_i,miso_data_i,recieve_data,tip_i,prdata_o,mstr_o,
		     cpol_o,cphase_o,lsbfe_o,spiswai_o,sppr_o,spr_o,spi_interrupt_req_o,pready_o,pslverr_o,send_data_o,mosi_data_o,
		     spi_mode_o);
always begin
	#(cycle/2);
	pclk = 1'b1;
	#(cycle/2);
	pclk = 1'b0;
	end
task initialize();begin
	pclk = 1'b0;
	preset = 1'b1;
	pwrite_i = 1'b0;
	psel_i = 1'b0;
	penable_i = 1'b0;
	ss_i = 1'b1;
	recieve_data =1'b0;
	tip_i = 1'b0;
	miso_data_i = 8'b0;
	paddr_i = 3'b0;
	end
endtask
task reset();begin
	@(negedge pclk);
	preset = 1'b0;
	@(negedge pclk);
	preset = 1'b1;
	end
endtask
task load_miso(input [7:0]a);begin
	@(negedge pclk);
	miso_data_i = a;
	end
endtask
task configure();begin
	@(negedge pclk);
	paddr_i = 3'd0;
	pwrite_i = 1'b1;
	penable_i = 1'b0;
	psel_i = 1'b1;
	pwdata_i = 8'b1111_0100;
	ss_i = 1'b1;
	tip_i = 1'b0;
	@(negedge pclk);
	penable_i = 1'b1;
	@(negedge pclk)
	penable_i = 1'b0;
	@(negedge pclk);
	paddr_i = 3'd1;
	pwrite_i = 1'b1;
	penable_i = 1'b1;
	psel_i = 1'b1;
	pwdata_i = 8'b1100_0010;
	@(negedge pclk);
	penable_i = 1'b0;
	@(negedge pclk);
	paddr_i = 3'd2;
	pwrite_i = 1'b1;
	penable_i = 1'b1;
	psel_i = 1'b1;
	pwdata_i = 8'b0001_0001;
	@(negedge pclk);
	penable_i = 1'b0;
	end
endtask
task write();begin
	@(negedge pclk);
	paddr_i = 3'b101;
	pwrite_i = 1'b1;
	psel_i =1'b1;
	penable_i = 1'b0;
	pwdata_i = 8'b11001111;
	tip_i = 0;
	@(negedge pclk);
	penable_i =1'b1;
	end
endtask
task read();begin
	@(negedge pclk);
	paddr_i = 3'b101;
	pwrite_i = 1'b0;
	psel_i = 1'b1;
	penable_i = 1'b0;
	@(negedge pclk);
	penable_i = 1'b1;
	end
endtask
initial begin
	initialize();
	reset();
	configure();
	#10;
	write();
	@(negedge pclk);
	read();
	#30;
	ss_i=1'b0;
	recieve_data =1'b1;
	#20;
	recieve_data = 1'b0;
	#500 $finish;
	end
endmodule

	
	
