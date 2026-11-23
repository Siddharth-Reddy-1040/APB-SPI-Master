module APB_interface(pclk,preset,paddr_i,pwrite_i,psel_i,penable_i,pwdata_i,ss_i,miso_data_i,recieve_data,tip_i,prdata_o,mstr_o,
		     cpol_o,cphase_o,lsbfe_o,spiswai_o,sppr_o,spr_o,spi_interrupt_req_o,pready_o,pslverr_o,send_data_o,mosi_data_o,
		     spi_mode_o);
input pclk,preset,pwrite_i,psel_i,penable_i,ss_i,miso_data_i,recieve_data,tip_i;
input [2:0] paddr_i;
input [7:0] pwdata_i;
output mstr_o,cpol_o,cphase_o,lsbfe_o,spiswai_o,pready_o,pslverr_o;
output reg send_data_o,spi_interrupt_req_o;
output reg [7:0] prdata_o;
output reg [7:0] mosi_data_o;
output [2:0]sppr_o,spr_o;
output [1:0]spi_mode_o;
reg [7:0]cr1,cr2,br,dr;
wire [7:0]sr;
wire write_en,read_en;
wire [7:0]crmask, brmask;
parameter IDLE = 3'b000;
parameter SETUP = 3'b001;
parameter ACESS = 3'b010;
parameter SPI_RUN = 3'b011;
parameter SPI_WAIT = 3'b100;
parameter SPI_STOP = 3'b101;
reg [2:0]stage_present_state,mode_present_state,stage_next_state,mode_next_state;
assign crmask = 8'b00011011;
assign brmask = 8'b01110111;
assign spi_mode_o = {cpol_o,cphase_o};
wire ss_oe, spe,sptie,spie,modfen,sptef,spif,modf;
always@(posedge pclk or negedge preset)begin
	if(!preset)begin
		stage_present_state <= IDLE;
		end
	else begin
		stage_present_state <= stage_next_state;
		end
	end
always@(*)begin
	case(stage_present_state)
		IDLE : if(psel_i && (!penable_i))begin
				stage_next_state = SETUP;
				end
			else begin
				stage_next_state = IDLE;	
				end
		SETUP : if(psel_i && penable_i)begin
				stage_next_state = ACESS;
				end
			else if(psel_i && (!penable_i))begin
				stage_next_state = SETUP;
				end
			else begin
				stage_next_state = IDLE;
				end
		 ACESS : if(psel_i)begin
				stage_next_state = SETUP;
				end
			 else begin
				stage_next_state = IDLE;
				end
		default : stage_next_state = IDLE;
	endcase
	end
always@(posedge pclk or negedge preset)begin
	if(!preset)begin
		mode_present_state <= SPI_RUN;
		end
	else begin
		mode_present_state <= mode_next_state;
		end
	end
always@(*)begin
	case(mode_present_state)
		SPI_RUN : if(!spe)begin
				mode_next_state = SPI_WAIT;
				end
			else begin
				mode_next_state = SPI_RUN;	
				end
		SPI_WAIT : if(spiswai_o)begin
				mode_next_state = SPI_STOP;
				end
			else if(spe)begin
				mode_next_state = SPI_RUN;
				end
			else begin
				mode_next_state = SPI_WAIT;
				end
		 SPI_STOP : if(!spiswai_o)begin
				mode_next_state = SPI_WAIT;
				end
			 else if(spe)begin
				mode_next_state = SPI_RUN;
				end
			 else begin
				mode_next_state = SPI_STOP;
				end

		default : mode_next_state = SPI_RUN;
	endcase
	end
assign pready_o = (stage_present_state == ACESS)?1'b1:1'b0;
assign write_en = ((stage_present_state == ACESS) && pwrite_i)?1'b1:1'b0;
assign read_en = ((stage_present_state == ACESS) && !pwrite_i)?1'b1:1'b0;
assign pslverr_o = ((stage_present_state == ACESS) && write_en)?tip_i:1'b0;
assign sr = (!preset)? 8'b00100000 : {spif,1'b0,sptef,modf,4'b0000};
always@(posedge pclk or negedge preset)begin
	if(!preset)begin
		cr1 <= 8'h00;
		cr2 <= 8'h00;
		br  <= 8'h00;
		end
	else if(!write_en)begin
		cr1 <= cr1;
		cr2 <= cr2;
		br <= br;
		end
	else begin
		if(paddr_i == 3'b000)begin
			cr1 <= pwdata_i;
			end
		else if(paddr_i == 3'b001)begin
			cr2 <= pwdata_i & crmask;
			end
		else if(paddr_i == 3'b010)begin
			br <= pwdata_i & brmask;
			end
		else begin
			cr1 <= cr1;
			cr2 <= cr2;
			br <= br;
			end
		end
	end
always@(posedge pclk or negedge preset)begin
	if(!preset)begin
		dr <= 8'b00000000;
		end
	else if(write_en)begin
		if(paddr_i == 3'b101)begin
			dr <= pwdata_i;
			end
		else begin
			dr <= dr;
			end
		end
	else begin
		if((dr == pwdata_i) && (dr !== miso_data_i) && (spi_mode_o == 00 || spi_mode_o ==01))begin
			dr <= 8'b00000000;
			end
		else if(recieve_data && (spi_mode_o == 00 || spi_mode_o ==01))begin
			dr <= miso_data_i;
			end
		else begin
			dr <= dr;
			end
		end
	end
always@(posedge pclk or negedge preset)begin
	if(!preset)begin		
		send_data_o <= 1'b0;
		mosi_data_o <= 8'b00000000;
		end
	else if(write_en)begin
		send_data_o <= 1'b0;
		end
	else if((dr == pwdata_i) && (dr !== miso_data_i) && (spi_mode_o == 00 || spi_mode_o ==01))begin
		send_data_o <= 1'b1;
		mosi_data_o <= dr;
		end
	else begin
		send_data_o <= 1'b0;
		mosi_data_o <= mosi_data_o;
		end
	end
assign mstr_o = cr1[4];
assign lsbfe_o = cr1[0];
assign ss_oe = cr1[1];
assign cphase_o = cr1[2];
assign cpol_o = cr1[3];
assign sptie = cr1[5];
assign spe = cr1[6];
assign spie = cr1[7];
assign modfen = cr2[4];
assign spiswai_o = cr2[1];
assign sppr_o = br[6:4];
assign spr_o = br[2:0];
assign sptef = (dr == 8'b00000000)? 1'b1:1'b0;
assign spif = (dr == 8'b00000000)? 1'b1:1'b0;
assign modf = (!ss_i) && mstr_o && modfen && (!ss_oe);
always@(*)begin
	if(!read_en)begin
		prdata_o = 8'b00000000;
		end
	else begin
		case(paddr_i)
			3'd0 : prdata_o = cr1;
			3'd1 : prdata_o = cr2;
			3'd2 : prdata_o = br;
			3'd3 : prdata_o = sr;
			3'd5 : prdata_o = dr;
			default : prdata_o = 8'b00000000;
		endcase
		end
	end
always@(*)begin
	if(!((!spie) && (!sptie)))begin
		spi_interrupt_req_o = 1'b0;
		end
	else if(!sptie && spie)begin
		spi_interrupt_req_o = (spif || modf);
		end
	else begin
		spi_interrupt_req_o = (sptef || modf);
		end
	end
endmodule
		
		
		
	

		