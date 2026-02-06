import cocotb
from cocotb.triggers import RisingEdge, FallingEdge, ClockCycles
from cocotb.clock import Clock


@cocotb.test()
async def test_data_memory(dut):
    clock = Clock(dut.clk, 10 , units="ns")
    clock.start()

    dut.rst_n.value = 0
    
    await RisingEdge(dut.clk)
    dut.rst_n.value = 1
    dut.write_enable.value = 1
    dut.address.value = 0x00000004
    dut.write_data.value = 0xDEADBEEF

    await ClockCycles(dut.clk, 115)
    dut.rst_n.value = 1
    dut.write_enable.value = 0
    dut.address.value = 0x00000004
    dut.write_data.value = 0x00000000

    await ClockCycles(dut.clk, 10)
    
    assert dut.read_data.value == 0xDEADBEEF
 