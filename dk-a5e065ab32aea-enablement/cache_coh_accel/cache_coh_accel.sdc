# Set the default time format
set_time_format -unit ns -decimal_places 3

# Create shorthand names for the PLL-generated clocks
set F2H_CLOCK   [get_clocks {u_cache_coh_top|u_shell_subsys|u_clks_and_rsts|clks_and_rsts|u_sys_pll|iopll_0_outclk0}]
set LWH2F_CLOCK   [get_clocks {u_cache_coh_top|u_shell_subsys|u_clks_and_rsts|clks_and_rsts|u_sys_pll|iopll_0_outclk1}]
set CLOCK_100     [get_clocks {u_cache_coh_top|u_shell_subsys|u_clks_and_rsts|clks_and_rsts|u_sys_pll|iopll_0_outclk2}]

# Set asynchronous clock groups between hps_internal_osc and each PLL-generated clock domain.
set_clock_groups -asynchronous \
    -group [get_clocks {hps_internal_osc}] \
    -group $F2H_CLOCK \
    -group $LWH2F_CLOCK \
    -group $CLOCK_100 \

# Use -no_synchronizer for the following intra-clock false paths
set_false_path -no_synchronizer -from [get_registers {u_cache_coh_top|u_shell_subsys|u_clks_and_rsts|clks_and_rsts|fpga_reset_n_sync_0|dreg[1]}] -to [get_registers {u_cache_coh_top|u_fabric_subsys|u_cca_subsys|rst_controller|alt_rst_sync_uq1|altera_reset_synchronizer_int_chain[1]}]

# --- Source 1: PLL lock signal (feeds system_reset -> fpga_reset_n_sync async clear) ---
# --- fpga_reset_n_sync: async clear pin, all sources ---
# better constraint in order to keep the async clear path being analyzed by the timing analyzer 
set_multicycle_path -to [get_registers {u_cache_coh_top|u_shell_subsys|u_clks_and_rsts|clks_and_rsts|fpga_reset_n_sync_0|dreg[*]}] -setup -end 2
set_multicycle_path -to [get_registers {u_cache_coh_top|u_shell_subsys|u_clks_and_rsts|clks_and_rsts|fpga_reset_n_sync_0|dreg[*]}] -hold -end 1
set_multicycle_path -to [get_registers {u_cache_coh_top|u_shell_subsys|u_clks_and_rsts|clks_and_rsts|fpga_reset_n_sync_1|dreg[*]}] -setup -end 2
set_multicycle_path -to [get_registers {u_cache_coh_top|u_shell_subsys|u_clks_and_rsts|clks_and_rsts|fpga_reset_n_sync_1|dreg[*]}] -hold -end 1
