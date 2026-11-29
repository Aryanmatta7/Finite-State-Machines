# Finite-State Machines in Verilog

This repository explores how digital circuits use state to process one bit at a time. The sequence detectors remember how much of a bit pattern has matched. The serial adder remembers the carry from the previous bit position. The Verilog sources, testbenches, and recorded waveforms let you trace both behaviours clock by clock.

## Designs and waveforms

| Design | RTL | Recorded waveform |
| --- | --- | --- |
| Sequence detector | [sequence_detector.v](sequence_detector.v) | [sequence_detector.vcd](sequence_detector.vcd) |
| Alternate sequence detector | [sequence_detector_1.v](sequence_detector_1.v) | [sequence_detector_1.vcd](sequence_detector_1.vcd) |
| Serial adder | [serial_adder.v](serial_adder.v) | [serial_adder.vcd](serial_adder.vcd) |

### Sequence detection

In the four-state `0110` example, the progression is `S0 → S1 → S2 → S3` as the detector receives `0`, `1`, and `1`. In `S3`, a final `0` asserts `z`. This is a Mealy output because it depends on both the present state and the current input. At the next rising edge, that final `0` takes the detector back to `S1`, so it can also start the next match. For example, `0110110` contains two matches that share the middle `0`.

To inspect detection timing, open a detector waveform in GTKWave and display the clock, serial input, and detection output together. Compare the final input transition with the clock edge that advances the state. The stimulus is in [sequence_detector_tb.v](sequence_detector_tb.v).

### Serial addition

The adder processes the operands least significant bit first. For each pair of bits, the sum is `a ^ b ^ carry`. The next carry is `1` when at least two of the three inputs are `1`. For example, with an initial carry of `0`, adding `1` and `1` produces a sum bit of `0` and saves a carry of `1`. If both inputs are `0` on the following cycle, that saved carry produces a sum bit of `1`. See [serial_adder_tb.v](serial_adder_tb.v).

## Run the serial adder

From the repository root, compile the RTL and testbench with Icarus Verilog, run the simulation, and open the trace in GTKWave.

```sh
iverilog -o adder_run.vvp serial_adder.v serial_adder_tb.v
vvp adder_run.vvp
gtkwave serial_adder.vcd
```

## View the detector simulations

The repository includes both detector traces. Open either one directly from the repository root.

```sh
gtkwave sequence_detector.vcd
```

```sh
gtkwave sequence_detector_1.vcd
```
