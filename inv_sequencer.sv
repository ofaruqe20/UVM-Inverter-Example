`include "uvm_macros.svh"
import uvm_pkg::*;
//import inv_pkg::*;

class inv_sequencer extends uvm_sequencer #(inv_txn);
  `uvm_component_utils(inv_sequencer)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass
