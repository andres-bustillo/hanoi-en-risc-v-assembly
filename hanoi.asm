.text
	jal zero, main

hanoi:
	addi sp, sp, -20

	sw ra, 16(sp)
	sw s0, 12(sp)
	sw a1, 8(sp)
	sw a2, 4(sp)
	sw a3, 0(sp)

	addi t0, zero, 1

	beq s0, t0, hanoi_movimiento

hanoi_rec:
	addi s0, s0, -1

	lw a1, 8(sp)
	lw a2, 0(sp)
	lw a3, 4(sp)

	jal ra, hanoi

	lw ra, 16(sp)
	lw s0, 12(sp)
	lw a1, 8(sp)
	lw a2, 4(sp)
	lw a3, 0(sp)

hanoi_movimiento:
	addi t1, a1, 0

obtener_disco:
	lw t2, 0(t1)

	bne t2, zero, fin_obtener

	addi t1, t1, 32
	jal zero, obtener_disco

fin_obtener:
	sw zero, 0(t1)

	addi t3, s1, -1
	slli t3, t3, 5
	add t3, t3, a3

buscar_destino:
	lw t4, 0(t3)

	beq t4, zero, guardar_destino

	addi t3, t3, -32
	jal zero, buscar_destino

guardar_destino:
	sw t2, 0(t3)

	lw t0, 12(sp)
	addi t5, zero, 1
	beq t0, t5, hanoi_retorno

	addi s0, s0, -1

	lw a1, 4(sp)
	lw a2, 8(sp)
	lw a3, 0(sp)

	jal ra, hanoi

hanoi_retorno:
	lw ra, 16(sp)
	lw s0, 12(sp)
	lw a1, 8(sp)
	lw a2, 4(sp)
	lw a3, 0(sp)

	addi sp, sp, 20
	jalr zero, ra, 0

main:
	lui a1, 0x10010
	addi a2, a1, 4
	addi a3, a1, 8

	addi s0, zero, 3
	addi s1, s0, 0

	addi t6, a1, 0

	addi t0, zero, 1
	addi t1, s0, 1

for:
	bge t0, t1, exitfor

	sw t0, 0(a1)

	addi a1, a1, 32
	addi t0, t0, 1

	jal zero, for

exitfor:
	addi a1, t6, 0

	jal ra, hanoi

end:
