# Ma nguon 5 - phan bac dien nang
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
nl:     .asciiz "\n"

.text
.globl main
main:
  li  $v0, 4
  la  $a0, prompt
  syscall
  li  $v0, 5            # doc kWh, ket qua o $v0
  syscall
  add $s0, $v0, $zero   # $s0 = dien nang (kWh)

  # xac dinh bac (1..4), dat vao $s1
  slti $t0, $s0, 101    # $t0 = 1 neu kWh <= 100
  bne  $t0, $zero, B1
  slti $t0, $s0, 151    # kWh <= 150
  bne  $t0, $zero, B2
  slti $t0, $s0, 201    # kWh <= 200
  bne  $t0, $zero, B3
  li   $s1, 4           # kWh >= 201
  j    Print
B1:
  li   $s1, 1
  j    Print
B2:
  li   $s1, 2
  j    Print
B3:
  li   $s1, 3

Print:
  li  $v0, 4            # in "Bac: "
  la  $a0, msg
  syscall
  li  $v0, 1            # in so nguyen $s1
  add $a0, $s1, $zero
  syscall
  li  $v0, 4            # xuong dong
  la  $a0, nl
  syscall

  li  $v0, 10
  syscall