module slave_select(pclk,preset,mstr,spiswai,spi_mode,send_data,buad_rate_divisor,recieve_data,ss,tip);
input pclk,preset,mstr,spiswai,send_data;
input [1:0]spi_mode;
input [11:0] buad_rate_divisor;
output reg recieve_data,ss;
output tip;
reg rcv;
wire target;
reg [15:0] count;

assign target = buad_rate_divisor * 8;
always@(posedge pclk or negedge preset)begin
	if(!preset)begin
		count<=16'hffff;
		ss<=1'b1;
		rcv<=1'b0;
		end
	else if(!((spi_mode==2'b00 || (spi_mode==2'b01 && (!spiswai))) && mstr))begin
		count<=16'hffff;
		ss<=1'b1;
		rcv<=1'b0;
		end
	else if(send_data)begin
		count<=16'b0;
		ss<=1'b0;
		rcv<=1'b0;
		end
	else if(count <= target -1'b1)begin
		count<=count+1'b1;
		ss<=1'b0;
		rcv<=1'b0;
		end
	else begin
		count<=16'hffff;
		ss<=1'b1;
		rcv<=1'b1;
		end
	end
always@(posedge pclk or negedge preset)begin
	if(!preset)begin
		recieve_data<=1'b0;
		end
	else begin
		recieve_data<=rcv;
		end
	end
assign tip = ~ss;
endmodule

