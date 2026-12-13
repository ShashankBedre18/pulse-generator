# Creates the Vivado project and runs the simulation.
# From this folder:  vivado -mode batch -source create_project.tcl
set dir [file dirname [file normalize [info script]]]
create_project pulse_generator "$dir/vivado" -force
add_files "$dir/pulse_generator.v"
add_files -fileset sim_1 "$dir/tb_pulse_generator.v"
set_property top pulse_generator [current_fileset]
set_property top tb_pulse_generator [get_filesets sim_1]
set_property -name {xsim.simulate.runtime} -value {all} -objects [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
launch_simulation
