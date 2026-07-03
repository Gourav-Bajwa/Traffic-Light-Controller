`timescale 1s/1s

module tb_traffic_light;
    reg clk;
    reg Sa;
    reg Sb;
    wire Ra, Rb, Ga, Gb, Ya, Yb;

    // Connect to your traffic light module
    traffic_light uut (
        .clk(clk), .Sa(Sa), .Sb(Sb),
        .Ra(Ra), .Rb(Rb), .Ga(Ga), .Gb(Gb), .Ya(Ya), .Yb(Yb)
    );

    // Generate Clock: Toggles every 5 seconds (10s period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Apply the exact Force timeline up to 300 seconds
    initial begin
        // Tells Icarus to save waveform data for GTKWave
        $dumpfile("traffic.vcd");
        $dumpvars(0, tb_traffic_light);

        // t = 0
        Sa = 1; Sb = 0;

        #40;  // t = 40
        Sa = 0;

        #30;  // t = 70
        Sb = 1;

        #30;  // t = 100
        Sb = 0;

        #20;  // t = 120
        Sb = 1;

        #30;  // t = 150
        Sb = 0;

        #20;  // t = 170
        Sa = 1;

        #40;  // t = 210
        Sb = 1;

        #20;  // t = 230
        Sa = 0;

        #20;  // t = 250
        Sa = 1; Sb = 0;

        #20;  // t = 270
        Sb = 1;

        #30;  // t = 300
        $finish; // Stops the simulation
    end
endmodule
