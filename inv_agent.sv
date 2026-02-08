`include "uvm_macros.svh"
import uvm_pkg::*;
//import inv_pkg::*;

class inv_agent extends uvm_agent;
  `uvm_component_utils(inv_agent)

  inv_sequencer seqr;
  inv_driver    drv;
  inv_monitor   mon;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    seqr = inv_sequencer::type_id::create("seqr", this);
    drv  = inv_driver   ::type_id::create("drv",  this);
    mon  = inv_monitor  ::type_id::create("mon",  this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    drv.seq_item_port.connect(seqr.seq_item_export);
  endfunction
endclass
