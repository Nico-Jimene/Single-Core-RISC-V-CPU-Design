import cocotb
from cocotb.triggers import Timer

@cocotb.test()
async def test_register_file(dut):

    dut.clk <= 0
    dut.reset <= 1
    dut.write_en <= 0
    dut.write_sel <= 0
    dut.write_data <= 0
    dut.read_sel_1 <= 0
    dut.read_sel_2 <= 0


    await Timer(10, units='ns')
    dut.reset <= 0
    await Timer(10, units='ns')


    for _ in range(10):
        dut.clk <= 1
        await Timer(5, units='ns')
        dut.clk <= 0
        await Timer(5, units='ns')
