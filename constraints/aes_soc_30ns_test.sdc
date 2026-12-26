# Clock definition: 50 MHz
create_clock -name clk -period 30.000 [get_ports clk]

# Clock uncertainty
set_clock_uncertainty 0.2 [get_clocks clk]

# Input delays
set_input_delay 2.0 -clock clk [get_ports {uart_rx_pin rst_n}]

# Output delays
set_output_delay 2.0 -clock clk [get_ports {uart_tx_pin led_busy led_done led_error}]
set_output_delay 2.0 -clock clk [get_ports {led_data[*]}]
