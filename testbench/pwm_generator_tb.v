
`timescale 1ns/1ps

module pwm_generator_tb;

reg clk;
reg reset;
reg [6:0] duty_cycle;
wire pwm_out;

pwm_generator #(
    .PERIOD(100)
) uut (
    .clk(clk),
    .reset(reset),
    .duty_cycle(duty_cycle),
    .pwm_out(pwm_out)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;
    duty_cycle = 25;

    #20;
    reset = 0;

    #2000;
    duty_cycle = 50;

    #2000;
    duty_cycle = 75;

    #2000;
    $finish;
end

endmodule
