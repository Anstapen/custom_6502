// First simple gate. Connect push button to LED
module top (
    input wire btn,
    output wire pmod_led0
);

assign led = ~btn;

endmodule