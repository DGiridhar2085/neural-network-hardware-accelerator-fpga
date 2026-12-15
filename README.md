# CNN Hardware Accelerator in Verilog

A parameterised FPGA-oriented RTL implementation of a multi-channel 3x3 CNN convolution engine for Artix-7-class devices.

## Highlights

- 3x3 multiply-accumulate datapath
- Configurable input/output channel counts
- Configurable pixel, weight, and accumulator widths
- Signed two's-complement arithmetic
- Registered result and one-cycle valid pulse per output filter
- Self-checking behavioural testbench
- Vivado-compatible Verilog-2001 source

## Architecture

cnn_top -> conv_output -> conv_channel x OUT_CH -> conv_core x IN_CH

Each transaction presents one 3x3 window for every input channel and one 3x3 kernel for every input/output-channel pair. When valid_in is sampled high on a rising edge, the results are registered and valid_out pulses high for that result cycle.

## Default interface

| Signal | Width | Description |
| --- | ---: | --- |
| clk | 1 | Rising-edge clock |
| rstn | 1 | Active-low synchronous reset |
| valid_in | 1 | Input transaction qualifier |
| window_in | 216 | 3 channels x 9 pixels x 8 bits |
| weight_bank | 1728 | 8 filters x 3 channels x 9 weights x 8 bits |
| valid_out | 8 | One-cycle result-valid pulse per filter |
| acc_out | 256 | 8 signed 32-bit accumulators |

The packed buses use the same filter/channel ordering as the RTL part-selects.

## Run the simulation

With Icarus Verilog installed:

    iverilog -g2012 -Wall -o sim tb_cnn_top.v cnn_top.v conv_output.v conv_channel.v conv_core.v
    vvp sim

The self-checking testbench drives values 1..9 into each input channel with unit weights and expects 3 x (1+...+9) = 135 on every output channel. A non-zero simulator exit code indicates failure.

## Project files

- cnn_top.v: parameterised top-level wrapper
- conv_output.v: output-filter replication and bus slicing
- conv_channel.v: input-channel accumulation
- conv_core.v: single 3x3 signed MAC
- tb_cnn_top.v: self-checking simulation
- artix7_config.xdc: Artix-7 configuration constraints
- PNG/JPG files: architecture, synthesis, power, and waveform evidence

## Next steps

Add bias and activation stages, line buffers for streaming feature maps, stride/padding controls, and synthesis/timing/resource reports for a target board.

## License

MIT
