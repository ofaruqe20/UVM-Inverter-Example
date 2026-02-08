`include "uvm_macros.svh"
//`include "inv_txn.sv"
import uvm_pkg::*;
//import inv_pkg::*;

class inv_sequence extends uvm_sequence #(inv_txn);
  `uvm_object_utils(inv_sequence)

  int unsigned num_items = 20;

  function new(string name="inv_sequence");
    super.new(name);
  endfunction

  task body();
    inv_txn tx;
    repeat (num_items) begin
      tx = inv_txn::type_id::create("tx");
      start_item(tx);
      assert(tx.randomize());
      finish_item(tx);
    end
  endtask
endclass
