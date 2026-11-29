# Only a verified bundle selected by run_capture.py may invoke --program.
if {[catch {
    connect -url tcp:127.0.0.1:3121
    puts [targets]
    set cpus [targets -target-properties -filter {name =~ "ARM*#0"}]
    set chips [targets -target-properties -filter {name == "xc7z020"}]
    if {[llength $cpus]!=1 || [llength $chips]!=1} {error "Expected exactly one xc7z020 and core0"}
    if {[llength $argv]==4 && [lindex $argv 0] eq "--program"} {
        lassign [lrange $argv 1 end] bit init elf
        foreach p [list $bit $init $elf] {if {![file exists $p]} {error "Missing artifact $p"}}
        targets -set -filter {name =~ "ARM*#0"}
        stop
        rst -system
        after 1500
        targets -set -filter {name =~ "ARM*#1"}
        stop
        targets -set -filter {name == "xc7z020"}
        fpga -file $bit
        targets -set -filter {name =~ "ARM*#0"}
        stop
        source $init
        ps7_init
        ps7_post_config
        dow $elf
        con
        puts "TRNG_CAPTURE_ELF_STARTED"
    } else {puts "JTAG_DETECT_ONLY"}
    disconnect
} err]} {puts stderr "TRNG_ERROR: $err";exit 1}
exit 0
