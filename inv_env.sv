`include "uvm_macros.svh"
import uvm_pkg::*;
//import inv_pkg::*;

class inv_env extends uvm_env;
  `uvm_component_utils(inv_env)

  inv_agent      agent;
  inv_scoreboard scb;
  inv_coverage   cov;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agent = inv_agent     ::type_id::create("agent", this);
    scb   = inv_scoreboard::type_id::create("scb",   this);
    cov   = inv_coverage  ::type_id::create("cov",   this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    agent.mon.ap.connect(scb.imp);
    agent.mon.ap.connect(cov.analysis_export);
  endfunction
endclass
