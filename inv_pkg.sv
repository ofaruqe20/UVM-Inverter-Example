package inv_pkg;
  `include "uvm_macros.svh"
  import uvm_pkg::*;

  `include "inv_txn.sv"
  `include "inv_sequence.sv"
  `include "inv_sequencer.sv"
  `include "inv_driver.sv"
  `include "inv_monitor.sv"
  `include "inv_scoreboard.sv"
  `include "inv_coverage.sv"
  `include "inv_agent.sv"
  `include "inv_env.sv"
  `include "inv_test.sv"
endpackage
