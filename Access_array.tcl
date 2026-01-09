#!/usr/bin/tclsh
array set colorcount {
    red 1 
    green 5
    blue 4
    white 9
}
set lst [list red green yellow purple white]
foreach col $lst {
    catch {info exists $colorcount($col)} ret
    if {0 == $ret} {
        puts "\n EXISIST == $col == whose value is = $colorcount($col)"
    } else {
        puts "\n NoT Exist == $col"
    }
}