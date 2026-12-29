// // // // // // // // // // //
`timescale 1 ps / 1 ps
// // // // // // // // // // //
`default_nettype none
// // // // // // // // // // //
module testbench ();
    //==================================================================================================
    // Local Signals
    //==================================================================================================
    // Clock and reset
    logic clk25M;
    logic clk100M;

    // DUT signals
    logic fpga_reset_n;
    wire [3:0] fpga_led_pio;
    wire [3:0] fpga_dipsw_pio;
    wire [3:0] fpga_button_pio;

    // Tie off inputs to HPS
    assign fpga_button_pio = '0;
    assign fpga_dipsw_pio = '0;
    //==================================================================================================
    // DUT
    //==================================================================================================
    cache_coh_accel dut (
        //  HPS External Oscillator
        .hps_osc_clk                    (clk25M),
        //  FPGA fabric Clock
        .pll_refclk_100                 (clk100M),
        //  External warm reset
        // coming from MAX10 device which cleans it
        .fpga_reset_n                   (fpga_reset_n),
        //  Switches and LEDs
        // .fpga_user_leds              (fpga_led_pio),
        // .fpga_user_switches          (fpga_dipsw_pio),
        // .fpga_user_push_buttons      (fpga_button_pio),
        //
        //  HPS
        //
        //  HPS EMIF
        .emif_hps_emif_mem_0_mem_ck_t   (),
        .emif_hps_emif_mem_0_mem_ck_c   (),
        .emif_hps_emif_mem_0_mem_a      (),
        .emif_hps_emif_mem_0_mem_act_n  (),
        .emif_hps_emif_mem_0_mem_ba     (),
        .emif_hps_emif_mem_0_mem_bg     (),
        .emif_hps_emif_mem_0_mem_cke    (),
        .emif_hps_emif_mem_0_mem_cs_n   (),
        .emif_hps_emif_mem_0_mem_odt    (),
        .emif_hps_emif_mem_0_mem_reset_n(),
        .emif_hps_emif_mem_0_mem_par    (),
        .emif_hps_emif_mem_0_mem_alert_n('0),
        .emif_hps_emif_oct_0_oct_rzqin  ('0),
        .emif_hps_emif_ref_clk_0_clk    ('0),
        .emif_hps_emif_mem_0_mem_dqs_t  (),
        .emif_hps_emif_mem_0_mem_dqs_c  (),
        .emif_hps_emif_mem_0_mem_dq     (),
        //
        //  HPS Peripherals
        .usb31_io_vbus_det              ('0),
        .usb31_io_flt_bar               ('0),
        .usb31_io_usb_ctrl              (),
        .usb31_io_usb31_id              ('0),
        .usb31_phy_refclk_p             ('0),
        .usb31_phy_rx_serial_n          ('1),
        .usb31_phy_rx_serial_p          ('0),
        .usb31_phy_tx_serial_n          (),
        .usb31_phy_tx_serial_p          (),
        .hps_usb1_DATA0                 (),
        .hps_usb1_DATA1                 (),
        .hps_usb1_DATA2                 (),
        .hps_usb1_DATA3                 (),
        .hps_usb1_DATA4                 (),
        .hps_usb1_DATA5                 (),
        .hps_usb1_DATA6                 (),
        .hps_usb1_DATA7                 (),
        .hps_usb1_CLK                   ('0),
        .hps_usb1_STP                   (),
        .hps_usb1_DIR                   ('0),
        .hps_usb1_NXT                   ('0),
        .hps_jtag_tck                   ('0),
        .hps_jtag_tms                   ('0),
        .hps_jtag_tdo                   (),
        .hps_jtag_tdi                   ('0),
        .hps_sdmmc_CCLK                 (),
        .hps_sdmmc_CMD                  (),
        .hps_sdmmc_D0                   (),
        .hps_sdmmc_D1                   (),
        .hps_sdmmc_D2                   (),
        .hps_sdmmc_D3                   (),
        .hps_emac2_TX_CLK               (),
        .hps_emac2_RX_CLK               ('0),
        .hps_emac2_TX_CTL               (),
        .hps_emac2_RX_CTL               ('0),
        .hps_emac2_TXD0                 (),
        .hps_emac2_TXD1                 (),
        .hps_emac2_RXD0                 ('0),
        .hps_emac2_RXD1                 ('0),
        .hps_emac2_PPS                  (),
        .hps_emac2_PPS_TRIG             ('0),
        .hps_emac2_TXD2                 (),
        .hps_emac2_TXD3                 (),
        .hps_emac2_RXD2                 ('0),
        .hps_emac2_RXD3                 ('0),
        .hps_emac2_MDIO                 (),
        .hps_emac2_MDC                  (),
        .hps_uart0_RX                   ('0),
        .hps_uart0_TX                   (),
        .hps_i3c1_SDA                   (),
        .hps_i3c1_SCL                   (),
        .hps_gpio0_io0                  (),
        .hps_gpio0_io1                  (),
        .hps_gpio0_io11                 (),
        .hps_gpio1_io3                  (),
        .hps_gpio1_io4                  ()
        //
    );
    //==================================================================================================
    // clk and reset
    //==================================================================================================
    // Clock generators -- 25 MHz
    initial begin
        clk25M <= 1'b0;
        forever begin
            #20ns clk25M <= ~clk25M;  // 25MHz
        end
    end
    // Clock generators -- 100 MHz
    initial begin
        clk100M <= 1'b0;
        forever begin
            #5ns clk100M <= ~clk100M;  // 100MHz
        end
    end
    // ==================================================================================================
    //     Simulation Main
    // ==================================================================================================
    // Crete a simulation watchdog to avoid infinite simulation runs
    initial begin
        #5ms;  // 5ms simulation timeout
        $display("Test Timeout...");
        $display("Baseline Simulation Test Failed!");
`ifdef ENABLE_VCS_DEBUG
        $vcdplusclose;
`endif
        $finish;
    end
    initial begin
`ifdef ENABLE_VCS_DEBUG
        // Enable VPD waveform dumping (only for VCS)
        $vcdpluson(0, testbench);
        $vcdplusmemon(0, testbench);
`endif
        // // // // // // // // // // // //
        $display("Init Reset");
        fpga_reset_n = 1'b1;
        $display("Assert Reset");
        fpga_reset_n = 1'b0;
        // // // // // // // // // // // //
        // Hold reset for 50 clock cycles
        repeat (50) @(posedge clk100M);
        // // // // // // // // // // // //
        $display("De-assert Reset");
        fpga_reset_n = 1'b1;
        #10ns;
        // // // // // // // // // // // //
        $display("Waiting for Resets to de-assert");
        fork : wait_reset_main
            begin
                fork
                    begin
                        while (dut.f2h_reset_n != 1'b1) begin
                            @clk100M;
                        end
                    end
                    begin
                        while (dut.lwh2f_reset_n != 1'b1) begin
                            @clk100M;
                        end
                    end
                    begin
                        while (dut.reset_n_100 != 1'b1) begin
                            @clk100M;
                        end
                    end
                join
            end
            begin
                #10000ns $fatal("INIT_DONE not asserted");
            end
        join_any
        disable wait_reset_main;
        // // // // // // // // // // // //
        $display("resets deasserted - INIT_DONE");

        $display("Reset successfully de-asserted");
        $display("CCA Simulation Test Passed!");

`ifdef ENABLE_VCS_DEBUG
        $vcdplusclose;
`endif
        #0 $finish(1);
    end
endmodule
