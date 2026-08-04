module full_wave_rectifier(
    input signed [7:0] vin,
    output reg [7:0] vout
);

always @(*) begin
    if(vin < 0)
        vout = -vin;
    else
        vout = vin;
end

endmodule