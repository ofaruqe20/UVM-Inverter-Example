`include "uvm_macros.svh"
import uvm_pkg::*;
//import inv_pkg::*;

class inv_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(inv_scoreboard)

  uvm_analysis_imp #(inv_txn, inv_scoreboard) imp;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    imp = new("imp", this);
  endfunction

  function void write(inv_txn tx);
    bit y_exp;
    y_exp = ~tx.a;

    if (tx.y !== y_exp) begin
      `uvm_error("INV_SCB",
        $sformatf("Mismatch: a=%0b y=%0b (exp=%0b)", tx.a, tx.y, y_exp))
    end
    else begin
	`uvm_info("INV_SCB",
	$sformatf("Match: a=%0b y=%0b", tx.a, tx.y),
	UVM_MEDIUM)
    end
  endfunction
endclass
