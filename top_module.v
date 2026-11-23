module top_module(pclk,preset,pwrite_i,psel_i,penable_i,miso_i,paddr_i,pwdata_i,ss_o,sclk_o,
			spi_interrupt_req_o,mosi_o,pready_o,pslverr_o,prdata_o);
input pclk,preset,pwrite_i,psel_i,penable_i,miso_i;
input [2:0] paddr_i;
input [7:0] pwdata_i;
output ss_o,sclk_o,spi_interrupt_req_o, mosi_o,pready_o,pslverr_o;
output [7:0]prdata_o;
wire mstr_c,spiswai_c,send_data_c,ss_c,tip_c,cpol_c,cphase_c,recieve_data_c,lsbfe_c;
wire [1:0]spi_mode_c;
wire [2:0] spr_c,sppr_c;
wire [11:0]buad_rate_c;
wire [7:0]mosi_data_c,miso_data_c;
wire sclk_c,miso_recieve_c,miso_recieve_neg_c,mosi_send_c,mosi_send_neg_c;
assign sclk_o = sclk_c;
assign ss_o = ss_c;
APB_interface uut1(.pclk(pclk),.preset(preset),.paddr_i(paddr_i),.pwrite_i(pwrite_i),.psel_i(psel_i),
		    .penable_i(penable_i),.pwdata_i(pwdata_i),.ss_i(ss_o),.miso_data_i(miso_i),
		    .recieve_data(recieve_data_c),.tip_i(tip_c),.prdata_o(prdata_o),.mstr_o(mstr_c),
		    .cpol_o(cpol_c),.cphase_o(cphase_c),.lsbfe_o(lsbfe_c),.spiswai_o(spiswai_c),
		    .sppr_o(sppr_c),.spr_o(spr_c),.spi_interrupt_req_o(spi_interrupt_req_o),.pready_o(pready_o),
		    .pslverr_o(pslverr_o),.send_data_o(send_data_c),.mosi_data_o(mosi_data_c),
		    .spi_mode_o(spi_mode_c));

slave_select uut2(.pclk(pclk),.preset(preset),.mstr(mstr_c),.spiswai(spiswai_c),.spi_mode(spi_mode_c),.send_data(send_data_c),
		  .buad_rate_divisor(buad_rate_c),.recieve_data(recieve_data_c),.ss(ss_c),.tip(tip_c));  

buad_rate_generator uut3(.pclk(pclk),.preset_n(preset),.spi_mode(spi_mode_c),.spiswai_i(spiswai_c),
		    .sppr_i(sppr_c),.spr_i(spr_c),.cpol_i(cpol_c),.cphase_i(cphase_c),.ss_i(ss_c),.sclk_o(sclk_c),
		    .miso_recieve(miso_recieve_c),.miso_recieve_neg(miso_recieve_neg_c),.mosi_send(mosi_send_c),
		    .mosi_send_neg(mosi_send_neg_c),.buad_rate_divisor(buad_rate_c));

shift_register uut4(.pclk(pclk),.preset_n(preset),.ss(ss_c),.send_data(send_data_c),.lsbfe(lsbfe_c),.cphase(cphase_c),.cpol(cpol_c),
		    .miso_recieve(miso_recieve_c),.miso_recieve_neg(miso_recieve_neg_c),.mosi_send(mosi_send_c),
		    .mosi_send_neg(mosi_send_neg_c),.data_mosi(mosi_data_c),.miso(miso_i),.recieve_data(recieve_data_c),
		    .mosi(mosi_o),.data_miso_out(miso_data_c));

endmodule