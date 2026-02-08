`include "uvm_macros.svh"
import uvm_pkg::*;
//import inv_pkg::*;

class inv_driver extends uvm_driver #(inv_txn);
  `uvm_component_utils(inv_driver)

  virtual inv_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual inv_if)::get(this, "", "vif", vif))
      `uvm_fatal("DRV", "Failed to get virtual interface 'vif' from config_db")
  endfunction

  task run_phase(uvm_phase phase);
    inv_txn tx;

    forever begin
      seq_item_port.get_next_item(tx);

      // Drive DUT input
      vif.a = tx.a;

      // Allow combinational output to settle
      #1;

      seq_item_port.item_done();
    end
  endtask
endclass
