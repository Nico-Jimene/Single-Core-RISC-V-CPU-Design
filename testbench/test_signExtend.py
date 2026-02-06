import cocotb
from cocotb.triggers import Timer

@cocotb.test()
async def test_signOne(dut):
    
    dut.imm_input.value = 0
    dut.imm_src.value = 0
    dut.imm_ext.value = 0

    await Timer(10, units='ns')

    # B-Type Instruction   
    dut.imm_input.value = 0b11111111111111110000000000000000
    dut.imm_src.value = 0b10

    await Timer(5, units='ns')

    assert dut.imm_ext.value == 0b11111111111111111111011111100000

@cocotb.test()
async def test_signZero(dut):
    
    dut.imm_input.value = 0
    dut.imm_src.value = 0
    dut.imm_ext.value = 0

    await Timer(10, units='ns')

    # I-Type Instruction   
    dut.imm_input.value = 0b00000000000000001111111111111111
    dut.imm_src.value = 0b00

    await Timer(5, units='ns')
    
    assert dut.imm_ext.value == 0b00000000000000000000000000000000