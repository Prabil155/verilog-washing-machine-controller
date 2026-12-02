
`timescale 1ns / 1ps

module washing_machine (
    input clk,
    input rst,
    input start,
    input [2:0] cycle_select,

    output reg [3:0] water_level,
    output reg [3:0] spin_speed,
    output reg [6:0] time_remaining,
    output reg washing_active,
    output reg rinse_active,
    output reg spin_active,
    output reg cycle_complete
);

    // State declarations
    parameter IDLE     = 3'b000;
    parameter FILL     = 3'b001;
    parameter WASH     = 3'b010;
    parameter RINSE    = 3'b011;
    parameter DRAIN    = 3'b100;
    parameter SPIN     = 3'b101;
    parameter COMPLETE = 3'b110;

    reg [2:0] state, next_state;

    // Counters
    reg [15:0] wash_counter;
    reg [15:0] rinse_counter;
    reg [15:0] spin_counter;

    // Cycle duration settings
    reg [15:0] wash_limit;
    reg [15:0] rinse_limit;
    reg [15:0] spin_limit;

    // Select washing cycle
    always @(*) begin
        case (cycle_select)
            3'b000: begin
                wash_limit  = 16'd50000;
                rinse_limit = 16'd20000;
                spin_limit  = 16'd30000;
            end

            3'b001: begin
                wash_limit  = 16'd30000;
                rinse_limit = 16'd10000;
                spin_limit  = 16'd20000;
            end

            3'b010: begin
                wash_limit  = 16'd60000;
                rinse_limit = 16'd25000;
                spin_limit  = 16'd40000;
            end

            default: begin
                wash_limit  = 16'd50000;
                rinse_limit = 16'd20000;
                spin_limit  = 16'd30000;
            end
        endcase
    end

    // 1. Sequential state register
    always @(posedge clk or posedge rst) begin
        if (rst)
            state <= IDLE;
        else
            state <= next_state;
    end

    // 2. Next state logic
    always @(*) begin
        next_state = state;

        case (state)

            IDLE: begin
                if (start)
                    next_state = FILL;
            end

            FILL: begin
                if (water_level == 4'd15)
                    next_state = WASH;
            end

            WASH: begin
                if (wash_counter >= wash_limit)
                    next_state = RINSE;
            end

            RINSE: begin
                if (rinse_counter >= rinse_limit)
                    next_state = DRAIN;
            end

            DRAIN: begin
                if (water_level == 4'd0)
                    next_state = SPIN;
            end

            SPIN: begin
                if (spin_counter >= spin_limit)
                    next_state = COMPLETE;
            end

            COMPLETE: begin
                if (start)
                    next_state = IDLE;
            end

            default: next_state = IDLE;

        endcase
    end

    // 3. Output and counter logic
    always @(posedge clk or posedge rst) begin

        if (rst) begin

            water_level     <= 4'd0;
            spin_speed      <= 4'd0;
            washing_active  <= 1'b0;
            rinse_active    <= 1'b0;
            spin_active     <= 1'b0;
            cycle_complete  <= 1'b0;

            wash_counter    <= 16'd0;
            rinse_counter   <= 16'd0;
            spin_counter    <= 16'd0;

        end

        else begin

            // Default outputs
            washing_active <= 1'b0;
            rinse_active   <= 1'b0;
            spin_active    <= 1'b0;

            case (state)

                IDLE: begin
                    water_level    <= 4'd0;
                    spin_speed     <= 4'd0;
                    cycle_complete <= 1'b0;

                    wash_counter  <= 16'd0;
                    rinse_counter <= 16'd0;
                    spin_counter  <= 16'd0;
                end

                FILL: begin
                    if (water_level < 4'd15)
                        water_level <= water_level + 1'b1;
                end

                WASH: begin
                    washing_active <= 1'b1;
                    spin_speed <= 4'd5;

                    if (wash_counter < wash_limit)
                        wash_counter <= wash_counter + 1'b1;
                    else
                        wash_counter <= 16'd0;
                end

                RINSE: begin
                    rinse_active <= 1'b1;
                    spin_speed <= 4'd0;

                    if (rinse_counter < rinse_limit)
                        rinse_counter <= rinse_counter + 1'b1;
                    else
                        rinse_counter <= 16'd0;
                end

                DRAIN: begin
                    if (water_level > 4'd0)
                        water_level <= water_level - 1'b1;
                end

                SPIN: begin
                    spin_active <= 1'b1;
                    spin_speed <= 4'd15;

                    if (spin_counter < spin_limit)
                        spin_counter <= spin_counter + 1'b1;
                    else
                        spin_counter <= 16'd0;
                end

                COMPLETE: begin
                    washing_active <= 1'b0;
                    rinse_active   <= 1'b0;
                    spin_active    <= 1'b0;
                    spin_speed     <= 4'd0;
                    cycle_complete <= 1'b1;
                end

                default: begin
                    spin_speed <= 4'd0;
                end

            endcase
        end
    end

    // 4. Time remaining calculation
    always @(*) begin

        case (state)

            WASH: begin
                if (wash_counter < wash_limit)
                    time_remaining =
                        (wash_limit - wash_counter) / 1000;
                else
                    time_remaining = 7'd0;
            end

            RINSE: begin
                if (rinse_counter < rinse_limit)
                    time_remaining =
                        (rinse_limit - rinse_counter) / 1000;
                else
                    time_remaining = 7'd0;
            end

            SPIN: begin
                if (spin_counter < spin_limit)
                    time_remaining =
                        (spin_limit - spin_counter) / 1000;
                else
                    time_remaining = 7'd0;
            end

            default:
                time_remaining = 7'd0;

        endcase
    end

endmodule
