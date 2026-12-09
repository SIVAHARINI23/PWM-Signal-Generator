
module pwm_generator #(
    parameter PERIOD = 100
)(
    input wire clk,
    input wire reset,
    input wire [6:0] duty_cycle,
    output reg pwm_out
);

reg [31:0] counter;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        counter <= 0;
        pwm_out <= 0;
    end
    else begin
        if (counter >= PERIOD - 1)
            counter <= 0;
        else
            counter <= counter + 1;

        if (counter < (PERIOD * duty_cycle) / 100)
            pwm_out <= 1;
        else
            pwm_out <= 0;
    end
end

endmodule
