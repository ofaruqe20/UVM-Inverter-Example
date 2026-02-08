`include "uvm_macros.svh"
import uvm_pkg::*;
//import inv_pkg::*;


class inv_monitor extends uvm_monitor;
  `uvm_component_utils(inv_monitor)

  virtual inv_if vif;
  uvm_analysis_port #(inv_txn) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual inv_if)::get(this, "", "vif", vif))
      `uvm_fatal("MON", "Failed to get virtual interface 'vif' from config_db")
  endfunction

  task run_phase(uvm_phase phase);
    inv_txn tx;

    forever begin
      @(vif.a);
      #1;

      tx = inv_txn::type_id::create("tx");
      tx.a = vif.a;
      tx.y = vif.y;

      ap.write(tx);
    end
  endtask
endclass
