// First simple gate. Connect push button to LED
module top (
    input wire btn,
    output wire led
);

assign led = ~btn;

endmodule