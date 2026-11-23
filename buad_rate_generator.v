module buad_rate_generator(pclk,preset_n,spi_mode,spiswai_i,sppr_i,spr_i,cpol_i,cphase_i,ss_i,sclk_o,miso_recieve,miso_recieve_neg,mosi_send,mosi_send_neg,buad_rate_divisor);
input pclk,preset_n,cpol_i,cphase_i,ss_i,spiswai_i;
input [1:0]spi_mode;
input [2:0]sppr_i,spr_i;
output reg sclk_o;
output reg miso_recieve,miso_recieve_neg,mosi_send,mosi_send_neg;
output [11:0]buad_rate_divisor;
reg [11:0]count;
wire [11:0] x,y;
wire pr_sclk;
assign buad_rate_divisor = (sppr_i+1'b1)*2**(spr_i+1'b1);
assign x = ((buad_rate_divisor)/2)-1'b1;
assign y = ((buad_rate_divisor)/2)-1'b1-1'b1;
always@(posedge pclk or negedge preset_n)begin
	if(!preset_n)begin
		count<=12'b0;
		end
	else if(!(((spi_mode==2'b00) || ((spi_mode==2'b01) && !(spiswai_i))) && !ss_i))begin
		count<=12'b0;
		end
	else if(count == x)begin
		count<=12'b0;
		end
	else begin
		count<=count+1'b1;
		end
end
assign pr_sclk = cpol_i;
always@(posedge pclk or negedge preset_n)begin
	if(!preset_n)begin
		sclk_o <= pr_sclk;
		end
	else if(!(((spi_mode==2'b00) || ((spi_mode==2'b01) && !(spiswai_i))) && !ss_i))begin
		sclk_o <= pr_sclk;
		end
	else if(count==x)begin
		sclk_o <= ~sclk_o;
		end
	else begin
		sclk_o <= sclk_o;
		end
end
always@(posedge pclk or negedge preset_n)begin
	if(!preset_n)begin
		miso_recieve <= 1'b0;
		miso_recieve_neg <= 1'b0;
		end
	else if(cphase_i ^ cpol_i)begin
		if(!sclk_o)begin
			miso_recieve_neg <= 1'b0;
			end
		else if(count == x)begin
			miso_recieve_neg<=1'b1;
			end
		else begin
			miso_recieve_neg<=1'b0;
			end
		end
	else begin
		if(sclk_o)begin
			miso_recieve <= 1'b0;
			end
		else if(count == x)begin
			miso_recieve=1'b1;
			end
		else begin
			miso_recieve=1'b0;
			end
		end
end
always@(posedge pclk or negedge preset_n)begin
	if(!preset_n)begin
		mosi_send <= 1'b0;
		mosi_send_neg <= 1'b0;
		end
	else if(cphase_i ^ cpol_i)begin
		if(!sclk_o)begin
			mosi_send_neg <= 1'b0;
			end
		else if(count == y)begin
			mosi_send_neg=1'b1;
			end
		else begin
			mosi_send_neg=1'b0;
			end
		end
	else begin
		if(sclk_o)begin
			mosi_send <= 1'b0;
			end
		else if(count == y)begin
			mosi_send=1'b1;
			end
		else begin
			mosi_send=1'b0;
			end
		end
end

endmodule


