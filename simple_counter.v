module top (
    input wire clk,
    output wire pmod_led0
);

parameter ONE_SEC = 10_000_000;

reg [24:0] counter = 0;
reg on = 0;

always @(posedge clk) begin
    if (counter == ONE_SEC - 1) begin
        counter <= 0;
        on <= ~on;
    end else begin
        counter <= counter +1;
    end
end

assign pmod_led0 = on;

endmodule