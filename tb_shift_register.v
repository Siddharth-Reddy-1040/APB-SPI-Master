module tb_shift_register();

reg pclk, preset_n, ss, send_data, lsbfe, cphase, cpol;
reg miso_recieve, miso_recieve_neg, mosi_send, mosi_send_neg;
reg miso, recieve_data;
reg [7:0] data_mosi;

wire mosi;
wire [7:0] data_miso_out;

parameter cycle = 10;

shift_register uut(
    pclk, preset_n, ss, send_data, lsbfe, cphase, cpol,
    miso_recieve, miso_recieve_neg, mosi_send, mosi_send_neg,
    data_mosi, miso, recieve_data, mosi, data_miso_out
);

// Clock generation
always begin
    #(cycle/2);
    pclk = 1'b1;
    #(cycle/2);
    pclk = 1'b0;
end

task initialize();
begin
    pclk = 1'b0;
    preset_n = 1'b1;
    ss = 1'b1;
    send_data = 1'b0;
    lsbfe = 1'b1;
    cphase = 1'b0;
    cpol = 1'b0;

    miso_recieve = 1'b0;
    miso_recieve_neg = 1'b0;
    mosi_send = 1'b0;
    mosi_send_neg = 1'b0;

    miso = 1'b0;
    recieve_data = 1'b0;
    data_mosi = 8'h00;
end
endtask

task reset();
begin
    @(negedge pclk);
    preset_n = 1'b0;

    @(negedge pclk);
    preset_n = 1'b1;
end
endtask

task load_mosi(input [7:0] a);
begin
    @(negedge pclk);
    data_mosi = a;
    send_data = 1'b1;

    @(negedge pclk);
    send_data = 1'b0;
end
endtask

task send_bit();
begin
    @(negedge pclk);
    mosi_send = 1'b1;

    @(negedge pclk);
    mosi_send = 1'b0;
end
endtask

task receive_bit(input bit_value);
begin
    @(negedge pclk);
    miso = bit_value;
    miso_recieve = 1'b1;

    @(negedge pclk);
    miso_recieve = 1'b0;
end
endtask

initial begin
    initialize();
    reset();

    cpol = 1'b0;
    cphase = 1'b0;
    lsbfe = 1'b1;

    ss = 1'b0;

    load_mosi(8'b10101010);

    repeat(8) begin
        send_bit();
    end

    receive_bit(1'b1);
    receive_bit(1'b0);
    receive_bit(1'b1);
    receive_bit(1'b1);
    receive_bit(1'b0);
    receive_bit(1'b1);
    receive_bit(1'b0);
    receive_bit(1'b0);
    recieve_data = 1'b1;
    #100;
    $finish;
end

endmodule