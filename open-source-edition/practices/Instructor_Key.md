# Instructor key

## Lab 1A - AND gate
Expected outputs in input order: [0, 0, 0, 1]. Compare them with your prediction. The associated bench must pass 4 checks.

## Lab 1B - OR gate
Expected outputs in input order: [0, 1, 1, 1]. Compare them with your prediction. The associated bench must pass 4 checks.

## Lab 1C - NOT gate
Expected outputs in input order: [1, 0]. Compare them with your prediction. The associated bench must pass 2 checks.

## Lab 1D - NAND gate
Expected outputs in input order: [1, 1, 1, 0]. Compare them with your prediction. The associated bench must pass 4 checks.

## Lab 1E - NOR gate
Expected outputs in input order: [1, 0, 0, 0]. Compare them with your prediction. The associated bench must pass 4 checks.

## Lab 1F - XOR gate
Expected outputs in input order: [0, 1, 1, 0]. Compare them with your prediction. The associated bench must pass 4 checks.

## Lab 1G - XNOR gate
Expected outputs in input order: [1, 0, 0, 1]. Compare them with your prediction. The associated bench must pass 4 checks.

## Lab 1H - Integrating all seven logic gates
1. Use the same four a,b input pairs. NOT a repeats for the two values of b. If any gate output changes, it violates the corresponding row.
2. y=(~s & d0) | (s & d1); in other words, y equals d0 when s=0, and d1 when s=1.
3. The input 11, where XOR=0 and OR=1; the other pairs agree. Restore the original expression.

## Lab 2 - Half adder
1. xor (sum,a,b); and (carry,a,b); the truth table is the same.
2. The 10 input gives carry=0, sum=1; then 11 gives carry=1, sum=0.
3. The fault is expected at 11, where the reference expects 10 and the mutated design produces 11. After the recovery, the normal run must pass.

## Lab 3 - Full adder
1. The continuous assigns for sum and cout must produce the same eight rows.
2. ha0 adds a+b, and ha1 adds s1+cin. The carry out is c1 OR c2.
3. 001: with the original wiring, b=0 and cin=1 give the expected sum=1. When miswired, ha1 sees b=0 and produces sum=0.

## Lab 4 - Four-bit ripple-carry adder
1. Use 8 stages, c[8:0], cout=c[8]. The 9-bit expected results are 000,100,1FF in hex.
2. a + (b XOR {WIDTH{sub}}) + sub. In subtraction, cout=1 indicates no unsigned borrow.
3. If both agree over the chosen vectors, the function is verified for those vectors. On the other hand, the actual Fmax, area, routing delay and timing closure need synthesis/implementation and constraints.

## Lab 5 - D flip-flop with synchronous reset & enable
1. always @(posedge clk or posedge rst); here q resets immediately when rst rises, even between clocks.
2. Use input wire [3:0] d and output reg [3:0] q, with reset 4'd0. The reset/capture/hold tests can be used again.
3. It avoids races, and the state is observed after the nonblocking assignment update. Real hardware also needs setup/hold timing.

## Lab 6 - Four-bit binary counter
1. parameter WIDTH=4; reg [WIDTH-1:0] count; reset {WIDTH{1'b0}}. Check the 2^WIDTH increments and the rollover.
2. if(en) count <= up ? count+1'b1 : count-1'b1; check both boundaries, hold, and reset priority.
3. Use the board clock, a clock-enable tick, and external inputs that are synchronized/debounced. The exact pins and period come from the board manual.

## Lab 7 - Decade (modulo-10) counter
1. Use 5 as terminal count. Test 6 increments, the disabled hold at the terminal count, and the reset.
2. Both registers use the same clock. Combine the enable with the terminal condition of the units before the edge; otherwise, the registered tick would arrive one edge later.
3. step(1,1,0,0) while count=9. The count resets and no rollover pulse is reported.

## Lab 8 - Capstone: four-bit synchronous accumulator
1. Use a width-parameterized adder/register. Test 0,1,max-1,max, overflow, holds, repeated additions, reset and a reproducible random seed.
2. When en and next_carry, total<=4'hF. The carry still reports that an overflow was attempted on that edge. Verify repeated saturation and reset.
3. Requirement-to-test traceability: reset, update, disabled hold, flag, and all the state/data combinations. Separate simulation, synthesis and physical tests.

## Lab 9
1. Widen the intermediate operands and the result. The carry/no-borrow is computed separately.
2. Expected result/cout: FF/0, 00/1, 00/1, 7F/1, 80/0. In signed eight-bit arithmetic, the last two operations overflow.
3. Compare the actual reports, using the same device and constraints.
