# Read-only structural checks on the user's currently open, manually refreshed BD.
# No source update, module refresh, rewiring, save, generation, build or programming.
if {[llength [get_projects -quiet]]!=1} {error "Open D:/PVHop/pvhop.xpr first"}
if {![string equal -nocase [file normalize [get_property DIRECTORY [current_project]]] [file normalize {D:/PVHop}]]} {
    error "Expected current PVHop project, not a checkpoint"
}
if {[llength [get_bd_designs -quiet design_1]]!=1} {error "Open Block Design design_1 first"}
source [file join [file dirname [info script]] hop_v3_connections.tcl]
namespace eval hvcheck {
    variable good 0
    variable bad 0
    proc emit {ok label detail} {
        variable good;variable bad
        if {$ok} {incr good;puts "HV_OK $label $detail"} else {incr bad;puts "HV_FAIL $label $detail"}
    }
    proc pair {source sink} {
        set a [get_bd_pins -quiet $source];set b [get_bd_pins -quiet $sink]
        if {[llength $a]!=1 || [llength $b]!=1} {
            emit 0 $sink "missing pin: $source or $sink";return
        }
        set an [get_bd_nets -quiet -of_objects $a];set bn [get_bd_nets -quiet -of_objects $b]
        if {[llength $an]!=1 || [llength $bn]!=1} {
            emit 0 $sink "unconnected pin: $source or $sink";return
        }
        set left [::hv_names $an];set right [::hv_names $bn]
        emit [expr {$left eq $right}] $sink "source=$source net=$right expected=$left"
    }
    proc property {cell name expected} {
        set object [get_bd_cells -quiet $cell]
        if {[llength $object]!=1} {emit 0 $cell "missing cell";return}
        if {$name ni [list_property $object]} {emit 0 $cell "unavailable property $name";return}
        set value [get_property $name $object]
        if {[string is double -strict $value] && [string is double -strict $expected]} {
            set ok [expr {abs(double($value)-double($expected))<0.000001}]
        } else {set ok [expr {$value eq $expected}]}
        emit $ok $cell "$name=$value expected=$expected"
    }
    proc inputs {cell} {
        if {[llength [get_bd_cells -quiet $cell]]!=1} {emit 0 $cell "missing cell";return}
        foreach pin [get_bd_pins -quiet ${cell}/*] {
            if {[get_property DIR $pin] ne "I"} {continue}
            set connected [expr {[llength [get_bd_nets -quiet -of_objects $pin]]==1}]
            set detail "scalar input net"
            if {!$connected} {
                set owner [get_bd_intf_pins -quiet -of_objects $pin]
                if {[llength $owner]==1} {
                    set connected [expr {[llength [get_bd_intf_nets -quiet -of_objects $owner]]==1}]
                    set detail "bundled input via [::hv_names $owner]"
                }
            }
            emit $connected [lindex [::hv_names [list $pin]] 0] $detail
        }
        foreach pin [get_bd_intf_pins -quiet ${cell}/*] {
            emit [expr {[llength [get_bd_intf_nets -quiet -of_objects $pin]]==1}] [lindex [::hv_names [list $pin]] 0] "AXI/interface net"
        }
    }
    proc run {} {
        variable good;variable bad
        set good 0;set bad 0
        foreach {source sink} {
            processing_system7_0/FCLK_CLK0 aes_ccm_stream_wrapp_0/aclk
            processing_system7_0/FCLK_CLK0 hop_test_observer_0/src_clk
            processing_system7_0/FCLK_CLK0 hop_ila_src/clk
            processing_system7_0/FCLK_CLK1 prf_hopper_top_0/S_AXI_ACLK
            processing_system7_0/FCLK_CLK1 hop_test_observer_0/dst_clk
            processing_system7_0/FCLK_CLK1 hop_ila_dst/clk
            processing_system7_0/FCLK_CLK1 dds_compiler_0/aclk
            aes_ccm_stream_wrapp_0/aresetn hop_test_observer_0/src_resetn
            prf_hopper_top_0/S_AXI_ARESETN hop_test_observer_0/dst_resetn
            aes_ccm_stream_wrapp_0/hop_epoch_observed hop_test_observer_0/src_epoch
            aes_ccm_stream_wrapp_0/hop_slot_observed hop_test_observer_0/src_slot
            aes_ccm_stream_wrapp_0/hop_index hop_test_observer_0/src_index
            aes_ccm_stream_wrapp_0/hop_valid hop_test_observer_0/src_valid
            hop_test_observer_0/src_record hop_ila_src/probe0
            hop_test_observer_0/src_event hop_ila_src/probe1
            hop_test_observer_0/src_metadata hop_ila_src/probe2
            prf_hopper_top_0/center_bw hop_test_observer_0/dst_ftw
            prf_hopper_top_0/center_bw dds_compiler_0/s_axis_phase_tdata
            prf_hopper_top_0/valid hop_test_observer_0/dst_valid
            dds_compiler_0/s_axis_phase_tvalid hop_test_observer_0/phase_valid
            hop_test_observer_0/dst_record hop_ila_dst/probe0
            hop_test_observer_0/dst_event hop_ila_dst/probe1
        } {pair $source $sink}
        if {[llength [get_bd_pins -quiet dds_compiler_0/s_axis_phase_tready]]} {
            pair dds_compiler_0/s_axis_phase_tready hop_test_observer_0/phase_ready
        }
        foreach {cell name expected} {
            axi_dma_0 CONFIG.c_include_sg 1
            axi_dma_0 CONFIG.c_sg_include_stscntrl_strm 0
            hop_ila_src CONFIG.C_NUM_OF_PROBES 3
            hop_ila_src CONFIG.C_PROBE0_WIDTH 128
            hop_ila_src CONFIG.C_PROBE1_WIDTH 1
            hop_ila_src CONFIG.C_PROBE2_WIDTH 64
            hop_ila_src CONFIG.C_DATA_DEPTH 1024
            hop_ila_src CONFIG.C_EN_STRG_QUAL 1
            hop_ila_dst CONFIG.C_PROBE0_WIDTH 128
            hop_ila_dst CONFIG.C_PROBE1_WIDTH 1
            dds_compiler_0 CONFIG.Phase_Width 28
            dds_compiler_0 CONFIG.Phase_Increment Streaming
            processing_system7_0 CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ 20
            processing_system7_0 CONFIG.PCW_FPGA1_PERIPHERAL_FREQMHZ 200
        } {property $cell $name $expected}
        inputs aes_ccm_stream_wrapp_0
        inputs hop_test_observer_0
        puts "HV_CHECK_COUNTS pass=$good fail=$bad"
        if {$bad} {puts "HV_CHECK_RESULT=FAIL"} else {puts "HV_CHECK_RESULT=PASS"}
        puts "HV_CHECK_SCOPE=STRUCTURAL_ONLY; timing, bus-skew and board tests remain separate"
    }
}
hvcheck::run
