load_package vds
# project_new golden_top
# 
# Info: Current script was exported with Quartus Prime Pro Release 26.3.1 Build 84
# 
regexp {[\.0-9]+} $quartus(version) import_release
if {$import_release != "26.3.1"} {
	post_message -type error "Cannot import script exported from Quartus Prime Pro version \"26.3.1 Build 84\" into current release \"$import_release\".\n\tOpen, upgrade, and validate the original system in VDS to ensure design correctness."
	return
}
proc get_current_hier {} {
set current_hier [vds::get_current_hier]
if {$current_hier == "|"} {
	set current_hier ""
}
return $current_hier
}

project_open golden_top

vds::create_system nios_system -force
vds::create_cell -properties { parameters:EXPLICIT_CLOCK_RATE {50000000}  } -vlnv altera.com:ip:altera_clock_bridge: clock_in
vds::create_cell -properties { parameters:gui_cascade_outclk_index {5} parameters:gui_frac_multiply_factor {1} parameters:gui_fractional_cout {32} parameters:gui_number_of_clocks {3} parameters:gui_output_clock_frequency0 {80.0} parameters:gui_output_clock_frequency1 {80.0} parameters:gui_output_clock_frequency2 {80.0} parameters:gui_output_clock_frequency3 {50.0} parameters:gui_output_clock_frequency4 {74.25} parameters:gui_output_clock_frequency_ps0 {12500.0} parameters:gui_output_clock_frequency_ps1 {12500.0} parameters:gui_output_clock_frequency_ps2 {12500.0} parameters:gui_output_clock_frequency_ps3 {20000.0} parameters:gui_output_clock_frequency_ps4 {13468.013} parameters:gui_phase_shift1 {-200.0} parameters:gui_phase_shift2 {55.0} parameters:gui_phase_shift_deg1 {-70.0} parameters:gui_phase_shift_deg2 {125.0} parameters:gui_pll_auto_reset {true} parameters:gui_pll_type {S10_Simple} parameters:gui_ps_units1 {degrees} parameters:gui_ps_units2 {degrees} parameters:gui_reference_clock_frequency {50.0} parameters:gui_reference_clock_frequency_ps {20000.0} parameters:gui_simulation_type {false} parameters:gui_use_locked {false} parameters:hp_qsys_scripting_mode {false}  } -vlnv altera.com:ip:altera_iopll: iopll
vds::create_cell -vlnv altera.com:ip:altera_avalon_jtag_uart: jtag_uart
vds::create_cell -properties { parameters:ADDRESS_WIDTH {18} parameters:SYNC_RESET {1}  } -vlnv altera.com:ip:altera_avalon_mm_bridge: mm_bridge_peripheral
vds::create_cell -properties { parameters:peripheralRegionABase {524288} parameters:peripheralRegionASize {524288} parameters:resetSlave {sdram.axi4_slave}  } -vlnv altera.com:ip:intel_niosv_g: niosv_g
vds::create_cell -properties { parameters:initMemContent {false} parameters:initializationFileName {ram.hex} parameters:memorySize {524280}  } -vlnv altera.com:ip:intel_onchip_memory: onchip_memory
vds::create_cell -properties { parameters:captureEdge {true} parameters:direction {Input} parameters:edgeType {FALLING} parameters:generateIRQ {true} parameters:irqType {EDGE} parameters:simDrivenValue {4} parameters:width {4}  } -vlnv altera.com:ip:altera_avalon_pio: pio_key
vds::create_cell -properties { parameters:width {10}  } -vlnv altera.com:ip:altera_avalon_pio: pio_led
vds::create_cell -properties { parameters:captureEdge {true} parameters:direction {Input} parameters:edgeType {ANY} parameters:generateIRQ {true} parameters:irqType {EDGE} parameters:simDoTestBenchWiring {true} parameters:width {10}  } -vlnv altera.com:ip:altera_avalon_pio: pio_sw
vds::create_cell -properties { parameters:ACTIVE_LOW_RESET {1} parameters:SYNC_RESET {1}  } -vlnv altera.com:ip:altera_reset_bridge: reset_bridge
vds::create_cell -properties { parameters:ACTIVE_LOW_RESET {1} parameters:SYNCHRONOUS_EDGES {none}  } -vlnv altera.com:ip:altera_reset_bridge: reset_in
vds::create_cell -properties { parameters:outputType {Reset Interface}  } -vlnv altera.com:ip:intel_user_rst_clkgate: reset_release
vds::create_cell -properties { parameters:NUM_RESET_INPUTS {2} parameters:OUTPUT_RESET_SYNC_EDGES {both}  } -vlnv altera.com:ip:altera_reset_controller: rst_controller
vds::create_cell -properties { parameters:SDRAM_MHZ {80}  } -vlnv :ip:core_sdram_axi4:1.3 sdram
vds::create_cell -vlnv altera.com:ip:altera_avalon_sysid_qsys: sysid_qsys
vds::connect_interface_net -dest jtag_uart|avalon_jtag_slave -src mm_bridge_peripheral|m0
vds::assign_base_address -connection mm_bridge_peripheral.m0/jtag_uart.avalon_jtag_slave 0x0448
vds::connect_interface_net -dest jtag_uart|irq -src niosv_g|platform_irq_rx
vds::set_interrupt_irq -connection niosv_g.platform_irq_rx/jtag_uart.irq 0
vds::connect_interface_net -dest mm_bridge_peripheral|s0 -src niosv_g|data_manager
vds::assign_base_address -connection niosv_g.data_manager/mm_bridge_peripheral.s0 0x00080000
vds::lock_base_address -interface mm_bridge_peripheral|s0
vds::connect_interface_net -dest sysid_qsys|control_slave -src mm_bridge_peripheral|m0
vds::assign_base_address -connection mm_bridge_peripheral.m0/sysid_qsys.control_slave 0x0440
vds::connect_interface_net -dest pio_key|s1 -src mm_bridge_peripheral|m0
vds::assign_base_address -connection mm_bridge_peripheral.m0/pio_key.s1 0x0410
vds::connect_interface_net -dest pio_led|s1 -src mm_bridge_peripheral|m0
vds::assign_base_address -connection mm_bridge_peripheral.m0/pio_led.s1 0x0420
vds::connect_interface_net -dest pio_sw|s1 -src mm_bridge_peripheral|m0
vds::assign_base_address -connection mm_bridge_peripheral.m0/pio_sw.s1 0x0430
vds::connect_interface_net -dest pio_key|irq -src niosv_g|platform_irq_rx
vds::set_interrupt_irq -connection niosv_g.platform_irq_rx/pio_key.irq 1
vds::connect_interface_net -dest pio_sw|irq -src niosv_g|platform_irq_rx
vds::set_interrupt_irq -connection niosv_g.platform_irq_rx/pio_sw.irq 2
vds::connect_interface_net -dest sdram|axi4_slave -src niosv_g|instruction_manager
vds::assign_base_address -connection niosv_g.instruction_manager/sdram.axi4_slave 0x04000000
vds::connect_interface_net -dest niosv_g|dm_agent -src niosv_g|instruction_manager
vds::assign_base_address -connection niosv_g.instruction_manager/niosv_g.dm_agent 0x0000
vds::connect_interface_net -dest onchip_memory|s1 -src niosv_g|instruction_manager
vds::assign_base_address -connection niosv_g.instruction_manager/onchip_memory.s1 0x00100000
vds::connect_interface_net -dest sdram|axi4_slave -src niosv_g|data_manager
vds::assign_base_address -connection niosv_g.data_manager/sdram.axi4_slave 0x04000000
vds::connect_interface_net -dest niosv_g|dm_agent -src niosv_g|data_manager
vds::assign_base_address -connection niosv_g.data_manager/niosv_g.dm_agent 0x0000
vds::connect_interface_net -dest onchip_memory|s1 -src niosv_g|data_manager
vds::assign_base_address -connection niosv_g.data_manager/onchip_memory.s1 0x00100000
vds::connect_interface_net -dest niosv_g|timer_sw_agent -src niosv_g|data_manager
vds::assign_base_address -connection niosv_g.data_manager/niosv_g.timer_sw_agent 0x00011000
vds::lock_base_address -interface onchip_memory|s1
vds::export_interface_pin sdram|sdram sdram
vds::export_pin clock_in|in_clk clk
vds::connect_net -src clock_in|out_clk -dest iopll|refclk
vds::connect_net -src iopll|outclk0 -dest jtag_uart|clk
vds::connect_net -src iopll|outclk0 -dest mm_bridge_peripheral|clk
vds::connect_net -src iopll|outclk0 -dest niosv_g|clk
vds::connect_net -src iopll|outclk0 -dest pio_key|clk
vds::connect_net -src iopll|outclk0 -dest pio_led|clk
vds::connect_net -src iopll|outclk0 -dest pio_sw|clk
vds::connect_net -src iopll|outclk0 -dest reset_bridge|clk
vds::connect_net -src iopll|outclk0 -dest sysid_qsys|clk
vds::connect_net -src iopll|outclk0 -dest rst_controller|clk
vds::connect_net -src iopll|outclk0 -dest onchip_memory|clk1
vds::connect_net -src iopll|outclk0 -dest sdram|clock_sink
vds::export_pin iopll|outclk1 sdram_clk
vds::connect_net -src iopll|outclk2 -dest sdram|clock_sample_sink
vds::export_pin pio_key|external_connection key_external_connection
vds::export_pin pio_led|external_connection led_external_connection
vds::export_pin reset_in|in_reset reset
vds::connect_net -src reset_bridge|out_reset -dest iopll|reset
vds::connect_net -src reset_bridge|out_reset -dest jtag_uart|reset
vds::connect_net -src reset_bridge|out_reset -dest mm_bridge_peripheral|reset
vds::connect_net -src reset_bridge|out_reset -dest niosv_g|reset
vds::connect_net -src reset_bridge|out_reset -dest pio_key|reset
vds::connect_net -src reset_bridge|out_reset -dest pio_led|reset
vds::connect_net -src reset_bridge|out_reset -dest pio_sw|reset
vds::connect_net -src reset_bridge|out_reset -dest sysid_qsys|reset
vds::connect_net -src reset_bridge|out_reset -dest onchip_memory|reset1
vds::connect_net -src reset_bridge|out_reset -dest sdram|reset_sink
vds::connect_net -src reset_in|out_reset -dest rst_controller|reset_in1
vds::connect_net -src reset_release|ninit_done -dest rst_controller|reset_in0
vds::connect_net -src rst_controller|reset_out -dest reset_bridge|in_reset
vds::export_pin pio_sw|external_connection sw_external_connection
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter HANDSHAKE qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } mm_bridge_peripheral.m0
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter HANDSHAKE qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } niosv_g.data_manager

vds::validate_system
vds::save_system nios_system

post_message "Script completed successfully."
