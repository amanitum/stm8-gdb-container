.stm8

.org 0x8080

start:
	LDW X, #0xFF
	LD A, #0xF
	NOP
	LDW Y, X

.org 0x8000
	INT     start
