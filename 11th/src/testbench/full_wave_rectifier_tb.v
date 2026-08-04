`timescale 1ns/1ps

module full_wave_rectifier_tb;

reg signed [7:0] vin;
wire [7:0] vout;

full_wave_rectifier uut(
    .vin(vin),
    .vout(vout)
);

initial begin

    $display("Time\tInput\tOutput");
    $monitor("%0t\t%d\t%d",$time,vin,vout);

    vin = -50;
    #10;

    vin = -20;
    #10;

    vin = -5;
    #10;

    vin = 0;
    #10;

    vin = 5;
    #10;

    vin = 20;
    #10;

    vin = 50;
    #10;

    vin = -100;
    #10;

    $finish;

end

endmodule