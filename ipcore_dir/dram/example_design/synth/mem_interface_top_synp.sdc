define_global_attribute         syn_global_buffers {2}
define_attribute          {v:work.dram_parameters_0} syn_hier {hard}
define_attribute          {v:work.dram} syn_hier {hard}
define_attribute          {v:work.dram_addr_gen_0} syn_hier {hard}
define_attribute          {v:work.dram_cal_ctl} syn_hier {hard}
define_attribute          {v:work.dram_cal_top} syn_hier {hard}
define_attribute          {v:work.dram_clk_dcm} syn_hier {hard}
define_attribute          {v:work.dram_cmd_fsm_0} syn_hier {hard}
define_attribute          {v:work.dram_cmp_data_0} syn_hier {hard}
define_attribute          {v:work.dram_controller_0} syn_hier {hard}
define_attribute          {v:work.dram_controller_iobs_0} syn_hier {hard}
define_attribute          {v:work.dram_data_gen_0} syn_hier {hard}
define_attribute          {v:work.dram_data_path_0} syn_hier {hard}
define_attribute          {v:work.dram_data_path_iobs_0} syn_hier {hard}
define_attribute          {v:work.dram_data_read_0} syn_hier {hard}
define_attribute          {v:work.dram_data_read_controller_0} syn_hier {hard}
define_attribute          {v:work.dram_data_write_0} syn_hier {hard}
define_attribute          {v:work.dram_dqs_delay_0} syn_hier {hard}
define_attribute          {v:work.dram_fifo_0_wr_en_0} syn_hier {hard}
define_attribute          {v:work.dram_fifo_1_wr_en_0} syn_hier {hard}
define_attribute          {v:work.dram_infrastructure} syn_hier {hard}
define_attribute          {v:work.dram_infrastructure_iobs_0} syn_hier {hard}
define_attribute          {v:work.dram_infrastructure_top} syn_hier {hard}
define_attribute          {v:work.dram_iobs_0} syn_hier {hard}
define_attribute          {v:work.dram_main_0} syn_hier {hard}
define_attribute          {v:work.dram_ram8d_0} syn_hier {hard}
define_attribute          {v:work.dram_rd_gray_cntr} syn_hier {hard}
define_attribute          {v:work.dram_s3_dm_iob} syn_hier {hard}
define_attribute          {v:work.dram_s3_dq_iob} syn_hier {hard}
define_attribute          {v:work.dram_s3_dqs_iob} syn_hier {hard}
define_attribute          {v:work.dram_tap_dly} syn_hier {hard}
define_attribute          {v:work.dram_test_bench_0} syn_hier {hard}
define_attribute          {v:work.dram_top_0} syn_hier {hard}
define_attribute          {v:work.dram_wr_gray_cntr} syn_hier {hard}

#clock constraints

define_clock -disable -name {clk_dcm0}  -period 6.024 -clockgroup default_clkgroup_2
define_clock          -name {infrastructure_top0.lvds_clk_input} -period 6.024 -clockgroup default_clkgroup_3
define_clock -disable -name {DCM_INST1}  -period 6.024 -clockgroup default_clkgroup_4


