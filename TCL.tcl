#Tcl script for total number of gate in verilog netlist.
proc noofGate {in}{
    set ifn [open $in r]
    set g {}
    set lineNumber 0
    while {[gets $inf line] >= 0} {
        if {[regexp -all "and+" $line m] | [regexp -all "or+" $line m] |[regexp -all "nor+" $line m] | [regexp -all "not+" $line m]}{
            set k [lindex $line 1]
            puts $k
            set g [append g "$k" ""]
        }elseif {[regexp -all  "Nmodule" $line n]} {
          break  
        }else {}
      #inc lineNUmber
    }
    puts "List of Number: $g"
    puts "total Number of Gates:[llength $g] "
    close $inf

}

noofGate "mucode.v"