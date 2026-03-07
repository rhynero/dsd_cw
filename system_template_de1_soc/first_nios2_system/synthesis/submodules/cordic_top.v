module cordic_top (
	input clk,
	input reset,
	input [31:0] a,
	input start,
	output [31:0] result,
	output reg done
	);
	
	localparam IDLE = 2'b00;
	localparam CONV1 = 2'b01;
	localparam CORDIC = 2'b10;
	localparam CONV2 = 2'b11;
	reg [1:0] state = IDLE;
	
	wire [22:0] angle_in, cos_out;
	reg cordic_start;
	wire cordic_done;
	
	conv_to_23 conv_to_23(
		.clk		(clk),
		.areset	(reset),
		.a			(a),
		.q			(angle_in)
	);
	
	cordic cordic(
		.clk		(clk),
		.areset	(reset),
		.start	(cordic_start),
		.angle_in	(angle_in),
		.cos_out	(cos_out),
		.done		(cordic_done)
	);
	
	conv_to_single conv_to_single(
		.clk		(clk),
		.areset	(reset),
		.a			(cos_out),
		.q			(result)
	);
	
	always @(posedge clk) begin
		if(reset) begin
			state <= IDLE;
			done <= 0;
			cordic_start <= 0;

		end else begin
			cordic_start <= 0;
			done <= 0;
			case(state)
				IDLE: begin
					state <= start ? CONV1 : IDLE;
					done <= 0;
				end
				CONV1: begin
					state <= CORDIC;
					cordic_start <= 1;
				end
				CORDIC: begin
					state <= cordic_done ? CONV2 : CORDIC;
				end
				CONV2: begin
					state <= IDLE;
					done <= 1;
				end
				default: begin
					state <= IDLE;
				end
			endcase
		end
	end
	
endmodule

	
	
	
	