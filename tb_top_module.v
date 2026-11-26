module tb_top_module();
reg pclk,preset,pwrite_i,psel_i,penable_i,miso_i;
reg [2:0] paddr_i;
reg [7:0] pwdata_i;
wire ss_o,sclk_o,spi_interrupt_req_o, mosi_o,pready_o,pslverr_o;
wire [7:0]prdata_o;
parameter cycle =10;
integer k;
top_module uut(pclk,preset,pwrite_i,psel_i,penable_i,miso_i,paddr_i,pwdata_i,ss_o,sclk_o,
			spi_interrupt_req_o,mosi_o,pready_o,pslverr_o,prdata_o);
always begin
	#(cycle/2);
	pclk =1'b1;
	#(cycle/2);
	pclk =1'b0;
	end
task initialize();begin
	pclk=1'b0;
	preset =1'b1;
	pwrite_i = 1'b0;
	psel_i=1'b0;
	penable_i=1'b0;
	miso_i=1'b0;
	paddr_i=3'b000;
	pwdata_i=8'b00000000;
	end
endtask
task reset();begin
	@(negedge pclk);
	preset = 1'b0;
	@(negedge pclk);
	preset = 1'b1;
	end
endtask
task configure(input [7:0]data, [2:0]addr);begin
	@(negedge pclk);
	paddr_i = addr;
	pwdata_i = data;
	psel_i = 1'b1;
	pwrite_i = 1'b1;
	penable_i = 1'b0;
	@(negedge pclk);
	penable_i = 1'b1;
	@(negedge pclk);
	wait(!pready_o);
	@(negedge pclk);
	psel_i = 1'b0;
	paddr_i = 0;
	penable_i = 1'b0;
	@(negedge pclk);
	end
endtask
task load_miso(input [7:0]a);begin
	wait(!ss_o);
	miso_i = a[0];
	for(k=1;k<8;k=k+1)begin
		@(posedge sclk_o);
		miso_i = a[k];
		end
	end
endtask
task spi_config_sr(input [3:0]b);begin
	@(negedge pclk);
	paddr_i =b;
	psel_i = 1'b1;
	pwrite_i = 1'b0;
	penable_i = 1'b0;
	@(negedge pclk);
	penable_i =1'b1;
	wait(pready_o);
	@(negedge pclk);
	psel_i =1'b0;
	penable_i = 1'b0;
	paddr_i = 0;
	@(negedge pclk);
	end
endtask
initial begin
	load_miso(8'b10110110);
	end
initial begin
	initialize();
	reset();
	configure(8'b11111011,3'd0);
	configure(8'b00010100,3'd1);
	configure(8'b00000001,3'd2);
	configure(8'b10100011,3'd5);
	spi_config_sr(3'd3);
	end
endmodule

