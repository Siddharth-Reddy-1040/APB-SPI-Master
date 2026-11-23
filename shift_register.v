module shift_register(pclk,preset_n,ss,send_data,lsbfe,cphase,cpol,miso_recieve,miso_recieve_neg,mosi_send,mosi_send_neg,data_mosi,miso,recieve_data,mosi,data_miso_out);
input pclk,preset_n,ss,send_data,lsbfe,cphase,cpol,miso_recieve,miso_recieve_neg,mosi_send,mosi_send_neg,miso,recieve_data;
input [7:0]data_mosi;
output reg mosi;
output [7:0]data_miso_out;
reg [7:0]sr,temp;
reg [2:0] count,count1,count2,count3;
assign data_miso_out =(recieve_data)?temp:8'd0;
always@(posedge pclk or negedge preset_n)begin
	if(!preset_n)begin
		sr<=8'd0;
		end
	else if(send_data)begin
		sr<=data_mosi;
		end
	else begin
		sr<=sr;
		end
	end
always@(posedge pclk or negedge preset_n)begin
	if(!preset_n)begin
		count2<=3'b000;
		count3<=3'd7;
		end
	else if(ss)begin
		count2<=count2;
		count3<=count3;
		end
	else if(cphase ^ cpol)begin
		if(lsbfe)begin
			if(!(count2<=3'd7))begin
				count2<=3'd0;
				end
			else if(miso_recieve_neg)begin
				count2<=count2+1'b1;
				end
			else begin
				count2<=count2;
				end
			end
		else begin
			if(!(count3>=3'd0))begin
				count3<=3'd7;
				end
			else if(miso_recieve_neg)begin
				count3<=count3-1'b1;
				end
			else begin
				count3<=count3;
				end
			end
		end
	else begin
		if(lsbfe)begin
			if(!(count2<=3'd7))begin
				count2<=3'd0;
				end
			else if(miso_recieve)begin
				count2<=count2+1'b1;
				end
			else begin
				count2<=count2;
				end
			end
		else begin
			if(!(count3>=3'd0))begin
				count3<=3'd7;
				end
			else if(miso_recieve)begin
				count3<=count3-1'b1;
				end
			else begin
				count3<=count3;
				end
			end
		end
	end
always@(posedge pclk or negedge preset_n)begin
	if(!preset_n)begin
		count<=3'b000;
		count1<=3'd7;
		end
	else if(ss)begin
		count<=count;
		count1<=count1;
		end
	else if(cphase ^ cpol)begin
		if(lsbfe)begin
			if(!(count<=3'd7))begin
				count<=3'd0;
				end
			else if(mosi_send_neg)begin
				count<=count+1'b1;
				end
			else begin
				count<=count;
				end
			end
		else begin
			if(!(count1>=3'd0))begin
				count1<=3'd7;
				end
			else if(mosi_send_neg)begin
				count1<=count1-1'b1;
				end
			else begin
				count1<=count1;
				end
			end
		end
	else begin
		if(lsbfe)begin
			if(!(count<=3'd7))begin
				count<=3'd0;
				end
			else if(mosi_send)begin
				count<=count+1'b1;
				end
			else begin
				count<=count;
				end
			end
		else begin
			if(!(count1>=3'd0))begin
				count1<=3'd7;
				end
			else if(mosi_send)begin
				count1<=count1-1'b1;
				end
			else begin
				count1<=count1;
				end
			end
		end
	end
always@(posedge pclk or negedge preset_n)begin
	if(!preset_n)begin
		temp<=8'h00;	
		end
	else if(ss)begin
		temp[count2]<=temp[count2];
		temp[count3]<=temp[count3];
		end
	else if(cphase ^ cpol)begin
		if(lsbfe)begin
			if(!(count2<=3'd7))begin
				count2<=3'd0;
				end
			else if(miso_recieve_neg)begin
				temp[count2]<=miso;
				end
			else begin
				temp[count2]<=temp[count2];
				end
			end
		else begin
			if(!(count3>=3'd0))begin
				count3<=3'd7;
				end
			else if(miso_recieve_neg)begin
				temp[count3]<=miso;
				end
			else begin
				temp[count3]<=temp[count3];
				end
			end
		end
	else begin
		if(lsbfe)begin
			if(!(count2<=3'd7))begin
				count2<=3'd0;
				end
			else if(miso_recieve)begin
				temp[count2]<=miso;
				end
			else begin
				temp[count2]<=temp[count2];
				end
			end
		else begin
			if(!(count3>=3'd0))begin
				count3<=3'd7;
				end
			else if(miso_recieve)begin
				temp[count3]<=miso;
				end
			else begin
				temp[count3]<=temp[count3];
				end
			end
		end
	end
always@(posedge pclk or negedge preset_n)begin
	if(!preset_n)begin
		mosi<=1'b0;
		end
	else if(ss)begin
		mosi<=mosi;
		end
	else if(cphase ^ cpol)begin
		if(lsbfe)begin
			if(!(count<=3'd7))begin
				count<=3'd0;
				end
			else if(mosi_send_neg)begin
				mosi<=sr[count];
				end
			else begin
				mosi<=mosi;
				end
			end
		else begin
			if(!(count1>=3'd0))begin
				count1<=3'd7;
				end
			else if(mosi_send_neg)begin
				mosi<=sr[count1];
				end
			else begin
				mosi<=mosi;
				end
			end
		end
	else begin
		if(lsbfe)begin
			if(!(count<=3'd7))begin
				count<=3'd0;
				end
			else if(mosi_send)begin
				mosi<=sr[count];
				end
			else begin
				mosi<=mosi;
				end
			end
		else begin
			if(!(count1>=3'd0))begin
				count1<=3'd7;
				end
			else if(mosi_send)begin
				mosi<=sr[count1];
				end
			else begin
				mosi<=mosi;
				end
			end
		end
	end
endmodule
