# 1011 Sequence Detector

Detects the bit sequence 1011 in a serial input, one bit per clock, overlapping matches included.

- `seq_mealy.v`: 4-state Mealy FSM. The output goes high in the same cycle as the last bit.
- `seq_universal.v`: shift-register version with the pattern as an input, used to cross-check the FSM.
- `tb_seq.v`: self-checking testbench.

## Results

- 3 directed sequences (18 checks) for overlap and wrong-bit recovery
- 10,000 random bits: both designs agree on every bit, 646 matches
- 0 errors out of 10,018 checks
- 3 bugs injected into the FSM, all 3 caught by the directed tests

The shift-register version has only been tested with pattern 1011 so far.

![Waveform for input 1011011](seq_waveform.png)

Input 1011011: the output goes high twice, because the 4th bit ends one match and starts the next.

## Run

    iverilog -Wall -o sim seq_mealy.v seq_universal.v tb_seq.v && vvp sim

## Credits

The FSM, the expected outputs and the bug tests are mine. I learned the shift-register method from an AI tutor and had its help with the testbench.
