`include "uvm_macros.svh"
import uvm_pkg::*;
//import inv_pkg::*;

class inv_coverage extends uvm_subscriber #(inv_txn);
  `uvm_component_utils(inv_coverage)

  bit t_a;

  covergroup cg;
    option.per_instance = 1;
    coverpoint t_a { bins a0 = {0}; bins a1 = {1}; }
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg = new();
  endfunction

  function void write(inv_txn t);
    t_a = t.a;
    cg.sample();
  endfunction
endclass
