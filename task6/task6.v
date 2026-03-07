module task6 
  (
	input clk,
	input reset,
   input [31:0]  a,
   input [31:0]  b,
   output [31:0]  result_add,
	output [31:0]  result_mul,
	output [31:0]  result_sub
   );
    
  
    
	fp_add u_fp_add(
        .clk(clk),
        .areset(reset),
        .a(a),
        .b(b),
        .q(result_add)
    );
	
	fp_sub u_fp_sub(
        .clk(clk),
        .areset(reset),
        .a(a),
        .b(b),
        .q(result_sub)
    );
	
	fp_mul u_fp_mul(
        .clk(clk),
        .areset(reset),
        .a(a),
        .b(b),
        .q(result_mul)
    );
	 
endmodule // mul_top 
