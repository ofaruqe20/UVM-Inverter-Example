`include "uvm_macros.svh"
import uvm_pkg::*;
import inv_pkg::*;

module tb_top_pkg;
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
