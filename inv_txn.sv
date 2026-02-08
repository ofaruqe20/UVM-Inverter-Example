`include "uvm_macros.svh"
import uvm_pkg::*;

class inv_txn extends uvm_sequence_item;
  rand bit a;
       bit y; // sampled by monitor

  `uvm_object_utils(inv_txn)

  function new(string name="inv_txn");
    super.new(name);
  endfunction
endclass
