import cocotb
from cocotb.triggers import Timer

@cocotb.test()
async def test_aluADD(dut):
    
    dut.src_a.value = 0
    dut.src_b.value = 0
    dut.alu_control.value = 0

    await Timer(10, units='ns')

    dut.src_a.value = 1
    dut.src_b.value = 2
    dut.alu_control.value = 0b000

    await Timer(5, units='ns')
    
    assert dut.alu_result.value == (int(dut.src_a.value) + int(dut.src_b.value))

@cocotb.test()
async def test_aluZero(dut):
    dut.src_a.value = 0
    dut.src_b.value = 0
    dut.alu_control.value = 0

    await Timer(10, units='ns')

    dut.src_a.value = 10
    dut.src_b.value = 10
    dut.alu_control.value = 0b001
    await Timer(5, units='ns')
    
    assert dut.alu_result.value == (int(dut.src_a.value) - int(dut.src_b.value))
    assert dut.zero.value == 1