vlib work
vmap work work
vlog -work work testbench1.v

# Load the simulation
vsim -novopt work.tb

# Run simulation and log waveforms only if needed
if {$waveform_needed} {
    add wave -r *
    log -r /*
}
