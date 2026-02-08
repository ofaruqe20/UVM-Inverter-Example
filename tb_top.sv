//UVM interter Example
//Written by: Omar Faruqe, PhD Candidate, University of Virginia
//Tested in Cadence Xcelium

`include "uvm_macros.svh"
import uvm_pkg::*;
import inv_pkg::*;

module tb_top;
  inv_if intf();

  inv_gate dut (
    .a(intf.a),
    .y(intf.y)
  );

  initial begin
    uvm_config_db#(virtual inv_if)::set(null, "uvm_test_top.env.*", "vif", intf);
    run_test("inv_test");
  end
endmodule
