`include "uvm_macros.svh"
import uvm_pkg::*;
//import inv_pkg::*;

class inv_test extends uvm_test;
  `uvm_component_utils(inv_test)

  inv_env env;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = inv_env::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    inv_sequence seq;

    phase.raise_objection(this);

    seq = inv_sequence::type_id::create("seq");
    seq.num_items = 50;
    seq.start(env.agent.seqr);

    #5;
    phase.drop_objection(this);
  endtask
endclass
