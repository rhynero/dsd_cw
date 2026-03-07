module cordic #(
    parameter WORD_LENGTH = 23,
    parameter ITER = 17
)(
    input logic clk,
    input logic areset,
    input logic start,
    input logic signed [WORD_LENGTH-1:0] angle_in, // fixed point in radians 1 signed, 1 quotient, 30 fractional
    output logic signed [WORD_LENGTH-1:0] cos_out, // fixed point
    // output logic signed [WORD_LENGTH-1:0] sin_out,
    // output logic signed [WORD_LENGTH-1:0] z_out,
    output logic done
);

// K = 0.6072529350088814 * 2^30 = 652032874
// for 2^21, K = 32'sd1273502
localparam logic [WORD_LENGTH-1:0] K = 23'sd1273502;
logic signed [WORD_LENGTH-1:0] ram [ITER-1:0]; // precomputed arctan values for each iteration

// take the arctan and then multiply by 2^21 
always_comb begin
    ram[0] = 23'sd1647099; // atan(2^-0)
    ram[1] = 23'sd972340; // atan(2^-1)
    ram[2] = 23'sd513757; // atan(2^-2)
    ram[3] = 23'sd260791; // atan(2^-3)
    ram[4] = 23'sd130902; // atan(2^-4)
    ram[5] = 23'sd65515; // atan(2^-5)
    ram[6] = 23'sd32765; // atan(2^-6)
    ram[7] = 23'sd16384; // atan(2^-7)
    ram[8] = 23'sd8192; // atan(2^-8)
    ram[9] = 23'sd4096; // atan(2^-9)
    ram[10] = 23'sd2048; // atan(2^-10)
    ram[11] = 23'sd1024; // atan(2^-11)
    ram[12] = 23'sd512; // atan(2^-12)
    ram[13] = 23'sd256; // atan(2^-13)
    ram[14] = 23'sd128; // atan(2^-14)
    ram[15] = 23'sd64; // atan(2^-15)
    ram[16] = 23'sd32; // atan(2^-16)
end

localparam int IW = WORD_LENGTH + 2;
logic signed [IW-1:0] x, y;
logic signed [WORD_LENGTH-1:0] z;
logic [$clog2(ITER)-1:0] i;

// assign z_out = z;

logic busy;

always_ff @(posedge clk or posedge areset) begin
        if (areset) begin
            busy <= 0;
            done <= 0;
            i    <= 0;
        end
        else begin
            if (start && !busy) begin
                // Initialize
                busy <= 1;
                done <= 0;
                i    <= 0;

                x <=  {2'b00, K};
                y <= '0;
                z <= angle_in;
            end
            else if (busy) begin
                if (i < ITER) begin
                    logic signed [IW-1:0] x_shift;
                    logic signed [IW-1:0] y_shift;

                    x_shift = x >>> i;
                    y_shift = y >>> i;

                    if (z >= 0) begin
                        x <= x - y_shift;
                        y <= y + x_shift;
                        z <= z - ram[i];
                    end
                    else begin
                        x <= x + y_shift;
                        y <= y - x_shift;
                        z <= z + ram[i];
                    end

                    i <= i + 1;
                end
                else begin
                    busy <= 0;
                    done <= 1;
                    
                    // Truncate guard bits
                    cos_out <= x[IW-3 -: WORD_LENGTH];
                    // sin_out <= y[IW-3 -: WORD_LENGTH];
                    // cos_out <= x;
                    // sin_out <= y;
                end
            end
            else begin
                done <= 0;
            end
        end
    end


endmodule
